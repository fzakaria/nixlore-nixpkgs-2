From: "dit7ya" <dit7ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aichat: init at 0.8.0
Date: Tue, 28 Mar 2023 14:39:09 +0000
Message-ID: <222232.rc1150730169@nixpkgs.nixlore.dev>
In-Reply-To: <222232.patch.4b2d66b7be52@nixpkgs.nixlore.dev>
References: <222232@nixpkgs.nixlore.dev> <222232.patch.4b2d66b7be52@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222232#discussion_r1150730169
X-GitHub-Login: dit7ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/aichat/default.nix b/pkgs/tools/misc/aichat/default.nix
> @@ -0,0 +1,31 @@
> +{ pkgs, lib, rustPlatform, fetchFromGitHub }:

```suggestion
{ lib, rustPlatform, fetchFromGitHub, pkg-config }:
```
