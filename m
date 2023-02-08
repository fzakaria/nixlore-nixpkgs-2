From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocfft: split base outputs for hydra
Date: Wed, 08 Feb 2023 04:53:27 +0000
Message-ID: <214606.rc1099648885@nixpkgs.nixlore.dev>
In-Reply-To: <214606.rc1098996883@nixpkgs.nixlore.dev>
References: <214606@nixpkgs.nixlore.dev> <214606.rc1098996883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214606#discussion_r1099648885
X-GitHub-Login: Madouura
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

I apologize. Sleep deprivation made me a bit dumb and stubborn.
It's fixed now.
In case it's relevant, bash does not allow hyphens in variable names and I don't think a hyphen is worth using a ``placeholder``.
