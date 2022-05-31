From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sigtop: init at 0.3.1
Date: Tue, 31 May 2022 23:57:02 +0000
Message-ID: <167497.rc886217843@nixpkgs.nixlore.dev>
In-Reply-To: <167497.patch.fe1ef16ea981@nixpkgs.nixlore.dev>
References: <167497@nixpkgs.nixlore.dev> <167497.patch.fe1ef16ea981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167497#discussion_r886217843
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/sigtop/default.nix b/pkgs/tools/backup/sigtop/default.nix
> @@ -0,0 +1,26 @@
> +{ stdenv, fetchFromGitHub, openssl, pkg-config }:
> +
> +stdenv.mkDerivation {
> +  name = "sigtop";
> +  version = "2022-03-21";

```suggestion
  version = "unstable-2022-05-27";
```
