From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pww: init at 0.0.6
Date: Thu, 08 Jun 2023 06:29:21 +0000
Message-ID: <236075.rc1222514832@nixpkgs.nixlore.dev>
In-Reply-To: <236075.patch.f7aaef709a92@nixpkgs.nixlore.dev>
References: <236075@nixpkgs.nixlore.dev> <236075.patch.f7aaef709a92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236075#discussion_r1222514832
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/wayland/pww/default.nix b/pkgs/tools/wayland/pww/default.nix
> @@ -0,0 +1,29 @@
> +{ lib, buildGoModule, makeWrapper, fetchFromGitHub, playerctl }:
> +buildGoModule rec {

Easier to read and will create simple diffs in the future.

```suggestion
{ lib
, buildGoModule
, makeWrapper
, fetchFromGitHub
, playerctl
}:

buildGoModule rec {
```
