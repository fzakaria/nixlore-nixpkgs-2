From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] treewide: switch to fetchFromGitHub
Date: Thu, 30 Dec 2021 03:29:21 +0000
Message-ID: <152297.rc776556801@nixpkgs.nixlore.dev>
In-Reply-To: <152297.patch.cb88231ce764@nixpkgs.nixlore.dev>
References: <152297@nixpkgs.nixlore.dev> <152297.patch.cb88231ce764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152297#discussion_r776556801
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/audio/libsmf/default.nix b/pkgs/development/libraries/audio/libsmf/default.nix
> @@ -1,11 +1,14 @@
> [...]
> -  src = fetchurl {
> -    url = "https://github.com/stump/libsmf/archive/${pname}-${version}.tar.gz";
> -    sha256 = "1527pcc1vd0l5iks2yw8m0bymcrnih2md5465lwpzw0wgy4rky7n";
> +
> +  src = fetchFromGitHub {
> +    owner = "stump";
> +    repo = "libsmf";
> +    rev = "libsmf-1.3";

```suggestion
    rev = "libsmf-${version)";
```
