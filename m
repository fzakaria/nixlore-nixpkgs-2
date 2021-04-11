From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mopidy: allow overriding in mopidyPackages scope
Date: Sun, 11 Apr 2021 21:15:53 +0000
Message-ID: <118478.rc611247070@nixpkgs.nixlore.dev>
In-Reply-To: <118478.rc609658372@nixpkgs.nixlore.dev>
References: <118478@nixpkgs.nixlore.dev> <118478.rc609658372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118478#discussion_r611247070
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/mopidy/default.nix b/pkgs/applications/audio/mopidy/default.nix
> @@ -1,46 +1,39 @@
> -{ newScope, python }:
> +{ lib, pkgs, python }:

```suggestion
{ lib, newScope, python }:
```
