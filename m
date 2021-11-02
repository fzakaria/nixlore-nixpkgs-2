From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] pkgs/applications: switch to fetchFromGitHub part 1
Date: Tue, 02 Nov 2021 14:37:21 +0000
Message-ID: <144241.rc741126951@nixpkgs.nixlore.dev>
In-Reply-To: <144241.patch.a76d49eaf8e4@nixpkgs.nixlore.dev>
References: <144241@nixpkgs.nixlore.dev> <144241.patch.a76d49eaf8e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144241#discussion_r741126951
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/gitstats/default.nix b/pkgs/applications/version-management/gitstats/default.nix
> @@ -1,13 +1,15 @@
> [...]
> -    url = "https://github.com/hoxu/gitstats/archive/55c5c285558c410bb35ebf421245d320ab9ee9fa.zip";
> -    sha256 = "1bfcwhksylrpm88vyp33qjby4js31zcxy7w368dzjv4il3fh2i59";
> +  src = fetchFromGitHub {
> +    owner = "hoxu";
> +    repo = "gitstats";
> +    rev = "55c5c285558c410bb35ebf421245d320ab9ee9fa";
> +    sha256 = "sha256-qUQB3aCRbPkbMoMf39kPQ0vil8RjXL8RqjdTryfkzK0=";
>      name = "${pname}-${version}" + "-src";

```suggestion
```
