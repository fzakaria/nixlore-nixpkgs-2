From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] psst: init at 0.1.0
Date: Mon, 07 Mar 2022 16:33:41 +0000
Message-ID: <151479.rc820883977@nixpkgs.nixlore.dev>
In-Reply-To: <151479.patch.8547a003aab9@nixpkgs.nixlore.dev>
References: <151479@nixpkgs.nixlore.dev> <151479.patch.8547a003aab9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151479#discussion_r820883977
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/psst/default.nix b/pkgs/applications/audio/psst/default.nix
> @@ -0,0 +1,39 @@
> +{ pkgs, lib, fetchFromGitHub, rustPlatform }:

```suggestion
{ lib, fetchFromGitHub, rustPlatform, list them here }:
```
We don't do this to make overrides easier and way more performant. Please list all packages heere individually.
