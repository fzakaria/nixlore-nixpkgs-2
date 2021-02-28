From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmopolitan: init at 0.3
Date: Sun, 28 Feb 2021 10:17:52 +0000
Message-ID: <114628.rc584272369@nixpkgs.nixlore.dev>
In-Reply-To: <114628.patch.5203f119314b@nixpkgs.nixlore.dev>
References: <114628@nixpkgs.nixlore.dev> <114628.patch.5203f119314b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114628#discussion_r584272369
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/cosmopolitan/default.nix b/pkgs/development/libraries/cosmopolitan/default.nix
> @@ -0,0 +1,45 @@
> +{ lib, stdenv, makeWrapper, runCommand, cosmopolitan }:
> +stdenv.mkDerivation {
> +  pname = "cosmopolitan-unstable";
> +  version = "20210228";
> +  src = builtins.fetchGit {

```suggestion
  version = "20210228";

  src = fetchFromGitHub {
```

Please convert the fetcher to fetchFromGitHub.
