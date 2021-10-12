From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sphinx: 4.0.2 -> 4.2.0
Date: Tue, 12 Oct 2021 18:41:47 +0000
Message-ID: <141329.rc727399755@nixpkgs.nixlore.dev>
In-Reply-To: <141329.patch.424d7df201d5@nixpkgs.nixlore.dev>
References: <141329@nixpkgs.nixlore.dev> <141329.patch.424d7df201d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141329#discussion_r727399755
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinx/default.nix b/pkgs/development/python-modules/sphinx/default.nix
> @@ -29,24 +29,16 @@
> [...]
>      repo = pname;
>      rev = "v${version}";
> -    sha256 = "sha256-0QdgHFX4r40BDHjpi9R40lXqT4n5ZgrIny+w070LZPE=";
> +    sha256 = "1i38n5bxqiycjwmiv9dl72r3f5ks4zmif30znqg8zilclbx6g16x";
>    };
>  
> -  patches = [
> -    (fetchpatch {

Please remove the unused fetchpatch from inputs.
