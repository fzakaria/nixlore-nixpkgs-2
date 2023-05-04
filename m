From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qc: init at 0.0.4
Date: Thu, 04 May 2023 07:38:28 +0000
Message-ID: <229827.rc1184651240@nixpkgs.nixlore.dev>
In-Reply-To: <229827.patch.8a00768ffb9b@nixpkgs.nixlore.dev>
References: <229827@nixpkgs.nixlore.dev> <229827.patch.8a00768ffb9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229827#discussion_r1184651240
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/qc/default.nix b/pkgs/development/tools/qc/default.nix
> @@ -0,0 +1,40 @@
> +{ buildGoModule, fetchFromGitHub, installShellFiles, lib }:

```suggestion
{ lib, buildGoModule, fetchFromGitHub, installShellFiles }:
```
