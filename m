From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scli: init at 0.6.1
Date: Tue, 18 May 2021 00:36:53 +0000
Message-ID: <122315.rc633952120@nixpkgs.nixlore.dev>
In-Reply-To: <122315.patch.20bb6ae50695@nixpkgs.nixlore.dev>
References: <122315@nixpkgs.nixlore.dev> <122315.patch.20bb6ae50695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122315#discussion_r633952120
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/scli/default.nix b/pkgs/applications/misc/scli/default.nix
> @@ -0,0 +1,32 @@
> +{ lib, buildPythonApplication, fetchFromGitHub, signal-cli, urwid
> +, urwid-readline, dbus }:
> +buildPythonApplication rec {
> +  pname = "scli";
> +  version = "0.6.1";
> +  src = fetchFromGitHub {

```suggestion
, urwid-readline, dbus }:

buildPythonApplication rec {
  pname = "scli";
  version = "0.6.1";

  src = fetchFromGitHub {
```
