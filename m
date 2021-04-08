From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.webexteamssdk: init at 1.6
Date: Thu, 08 Apr 2021 16:22:51 +0000
Message-ID: <118809.rc609876140@nixpkgs.nixlore.dev>
In-Reply-To: <118809.patch.4dc34642e366@nixpkgs.nixlore.dev>
References: <118809@nixpkgs.nixlore.dev> <118809.patch.4dc34642e366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118809#discussion_r609876140
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/webexteamssdk/default.nix b/pkgs/development/python-modules/webexteamssdk/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  pname = "webexteamssdk";
> +  version = "1.6";
> +
> +  src = fetchFromGitHub {
> +    owner = "CiscoDevNet";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "1m39kfmjh5bdymg2bn4vqf6jiknyniz669g4g5dh7v1sv93jxda7";

```
hash mismatch in fixed-output derivation '/nix/store/wnj87411rf892hfm71ms9adzi7aiw4r9-source':
  wanted: sha256:1m39kfmjh5bdymg2bn4vqf6jiknyniz669g4g5dh7v1sv93jxda7
  got:    sha256:0bw28ag1iqyqlxz83m4qb3r94kipv5mpf3bsvc8zv5vh4dv52bp2
```
