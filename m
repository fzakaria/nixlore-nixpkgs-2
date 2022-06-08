From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs-review: 2.6.4 -> 2.7.0
Date: Wed, 08 Jun 2022 00:25:18 +0000
Message-ID: <176820.rc891810835@nixpkgs.nixlore.dev>
In-Reply-To: <176820.patch.f4328e7b4aa7@nixpkgs.nixlore.dev>
References: <176820@nixpkgs.nixlore.dev> <176820.patch.f4328e7b4aa7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176820#discussion_r891810835
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nixpkgs-review/default.nix b/pkgs/tools/package-management/nixpkgs-review/default.nix
> @@ -1,24 +1,32 @@
>  { lib
>  , python3
>  , fetchFromGitHub
> -, nix
> +
> +, bubblewrap
>  , git
> +, nixStable

Revert this, it is an alias. `nix` is the stable (default) version.
