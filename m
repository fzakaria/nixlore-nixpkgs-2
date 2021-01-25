From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linkchecker: unstable-2020-08-15 -> 10.0.0
Date: Mon, 25 Jan 2021 11:46:53 +0000
Message-ID: <110447.rc563662599@nixpkgs.nixlore.dev>
In-Reply-To: <110447.rc562524865@nixpkgs.nixlore.dev>
References: <110447@nixpkgs.nixlore.dev> <110447.rc562524865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110447#discussion_r563662599
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/linkchecker/default.nix b/pkgs/tools/networking/linkchecker/default.nix
> @@ -4,13 +4,13 @@ with python3Packages;
> [...]
> +  version = "10.0.0";
>  
>    src = fetchFromGitHub {
>      owner = pname;
>      repo = pname;
> -    rev = "0086c28b3a419faa60562f2713346996062c03c2";
> -    sha256 = "0am5id8vqlqn1gb9jri0vjgiq5ffgrjq8yzdk1zc98gn2n0397wl";
> +    rev = "v" + version;

If we ever do treewide changes on this it would make it a lot easier to change when we don't need to think about this variant.
