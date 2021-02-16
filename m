From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/sourcehut: init
Date: Tue, 16 Feb 2021 01:02:50 +0000
Message-ID: <113244.rc576490147@nixpkgs.nixlore.dev>
In-Reply-To: <113244.r590822717@nixpkgs.nixlore.dev>
References: <113244@nixpkgs.nixlore.dev> <113244.r590822717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113244#discussion_r576490147
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/sourcehut/builds.nix b/pkgs/applications/version-management/sourcehut/builds.nix
> @@ -19,7 +19,7 @@ in buildPythonPackage rec {
>    src = fetchgit {
>      url = "https://git.sr.ht/~sircmpwn/builds.sr.ht";
>      rev = version;
> -    sha256 = "1w3rb685nqg2h0k3ag681svc400si9r1gy0sdim3wa2qh8glbqni";
> +    sha256 = "sha256:1wd9hn6ziz7xl3yfzby8pr2jhmnzxggmwr7iyvx508whkshal4sa";

```suggestion
    sha256 = "1wd9hn6ziz7xl3yfzby8pr2jhmnzxggmwr7iyvx508whkshal4sa";
```
