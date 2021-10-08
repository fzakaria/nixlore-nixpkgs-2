From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Update liquidsoap to 2.0.5
Date: Fri, 08 Oct 2021 07:41:45 +0000
Message-ID: <140777.rc724775286@nixpkgs.nixlore.dev>
In-Reply-To: <140777@nixpkgs.nixlore.dev>
References: <140777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140777#discussion_r724775286
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/alsa/default.nix b/pkgs/development/ocaml-modules/alsa/default.nix
> @@ -0,0 +1,27 @@
> +{ lib, buildDunePackage, fetchFromGitHub, dune-configurator, alsaLib }:

```suggestion
{ lib, buildDunePackage, fetchFromGitHub, dune-configurator, alsa-lib }:
```
