From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocfft: split base outputs for hydra
Date: Tue, 07 Feb 2023 17:39:43 +0000
Message-ID: <214606.rc1098996883@nixpkgs.nixlore.dev>
In-Reply-To: <214606.patch.4af7dad6255d@nixpkgs.nixlore.dev>
References: <214606@nixpkgs.nixlore.dev> <214606.patch.4af7dad6255d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214606#discussion_r1098996883
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/rocfft/default.nix b/pkgs/development/libraries/rocfft/default.nix
> @@ -19,13 +19,22 @@
> [...]
>      version = "5.4.2";
>  
>      outputs = [
>        "out"
> +      "zero"
> +      "one"
> +      "two"
> +      "three"

We should probably prefix those with ``lib-``.
