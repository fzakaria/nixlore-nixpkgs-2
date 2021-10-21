From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] geek-life: init at 0.1.2
Date: Thu, 21 Oct 2021 11:55:49 +0000
Message-ID: <142438.rc733599936@nixpkgs.nixlore.dev>
In-Reply-To: <142438.patch.11064e51076c@nixpkgs.nixlore.dev>
References: <142438@nixpkgs.nixlore.dev> <142438.patch.11064e51076c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142438#discussion_r733599936
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/geek-life/default.nix b/pkgs/applications/misc/geek-life/default.nix
> @@ -0,0 +1,26 @@
> +{ lib, buildGoModule, fetchFromGitHub }:
> +
> +buildGoModule rec{

```suggestion
buildGoModule rec {
```
