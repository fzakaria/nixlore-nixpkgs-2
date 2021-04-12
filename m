From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kotlin-language-server: init at 1.1.1
Date: Mon, 12 Apr 2021 02:07:04 +0000
Message-ID: <118348.rc611287503@nixpkgs.nixlore.dev>
In-Reply-To: <118348.patch.82af88c108f4@nixpkgs.nixlore.dev>
References: <118348@nixpkgs.nixlore.dev> <118348.patch.82af88c108f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118348#discussion_r611287503
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/kotlin-language-server/default.nix b/pkgs/development/tools/kotlin-language-server/default.nix
> @@ -0,0 +1,76 @@
> +{ lib, writeText, stdenv, fetchFromGitHub, jdk11, gradle, perl, kotlin, unzip }:
> +
> +let

```suggestion
let
  version = "1.1.1";
```
