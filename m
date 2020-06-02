From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-prefetch-github: 2.3.2 -> 2.4
Date: Tue, 02 Jun 2020 16:43:07 +0000
Message-ID: <89362.rc434021878@nixpkgs.nixlore.dev>
In-Reply-To: <89362.patch.9857b8b24ddd@nixpkgs.nixlore.dev>
References: <89362@nixpkgs.nixlore.dev> <89362.patch.9857b8b24ddd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89362#discussion_r434021878
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nix-prefetch-github/default.nix b/pkgs/development/python-modules/nix-prefetch-github/default.nix
> @@ -9,13 +9,17 @@
> [...]
>    pname = "nix-prefetch-github";
> -  version = "2.3.2";
> +  version = "2.4";
>  
>    src = fetchPypi {
>      inherit pname version;
> -    sha256 = "18xj618zjs13ib7f996fnl0xiqig0w48yns45nvy3xab55wximdx";
> +    sha256 = "sha256-PVB/cL0NVB5pHxRMjg8TLatvIvHjfCvaRWBanVHYT+E=";

We don't use SRI hashes since they don't work with Nix 2.0 which is the current minimal version to evaluate nixpkgs. See also #89308.
