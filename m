From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kubemq: init kubemq-community at 2.2.12 and kubemqctl at 3.5.1
Date: Fri, 11 Mar 2022 10:01:54 +0000
Message-ID: <163657.rc824563402@nixpkgs.nixlore.dev>
In-Reply-To: <163657.patch.e65da5e795e6@nixpkgs.nixlore.dev>
References: <163657@nixpkgs.nixlore.dev> <163657.patch.e65da5e795e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163657#discussion_r824563402
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/kubemqctl/default.nix b/pkgs/applications/networking/cluster/kubemqctl/default.nix
> @@ -0,0 +1,25 @@
> +{ lib, stdenv, buildGoModule, fetchFromGitHub, pkg-config }:

```suggestion
{ lib, stdenv, buildGoModule, fetchFromGitHub }:
```
