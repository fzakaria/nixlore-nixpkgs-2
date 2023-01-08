From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add 'cookbook', a simple recipe hoster
Date: Sun, 08 Jan 2023 18:33:03 +0000
Message-ID: <209725.rc1064184743@nixpkgs.nixlore.dev>
In-Reply-To: <209725.patch.de4f4f711c6d@nixpkgs.nixlore.dev>
References: <209725@nixpkgs.nixlore.dev> <209725.patch.de4f4f711c6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209725#discussion_r1064184743
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/cookbook/default.nix b/pkgs/servers/cookbook/default.nix
> @@ -0,0 +1,29 @@
> +{ lib, fetchFromGitHub, pythonPackages, buildPythonPackage }:
> +
> +buildPythonPackage rec {
> +  pname = "cookbook";
> +  version = "1.0.0";
> +  src = fetchFromGitHub {

```suggestion
  version = "1.0.0";

  src = fetchFromGitHub {
```
