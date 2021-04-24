From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] castty: init at 2020-11-10
Date: Sat, 24 Apr 2021 09:13:50 +0000
Message-ID: <120478.rc619633248@nixpkgs.nixlore.dev>
In-Reply-To: <120478.patch.544475b8e5f4@nixpkgs.nixlore.dev>
References: <120478@nixpkgs.nixlore.dev> <120478.patch.544475b8e5f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120478#discussion_r619633248
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/castty/default.nix b/pkgs/tools/misc/castty/default.nix
> @@ -0,0 +1,25 @@
> +{ stdenv, lib, fetchFromGitHub, libsoundio, lame }:
> +
> +stdenv.mkDerivation {
> +  pname = "castty";
> +  version = "2020-11-10";

```suggestion
  version = "unstable-2020-11-10";
```

Request for a release: https://github.com/dhobsd/castty/issues/41

Not a blocker.
