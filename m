From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] endlessh-go: init at 20220213
Date: Thu, 03 Mar 2022 20:31:39 +0000
Message-ID: <162540.rc819040413@nixpkgs.nixlore.dev>
In-Reply-To: <162540.patch.aff93f52880b@nixpkgs.nixlore.dev>
References: <162540@nixpkgs.nixlore.dev> <162540.patch.aff93f52880b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162540#discussion_r819040413
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/endlessh-go/default.nix b/pkgs/servers/endlessh-go/default.nix
> @@ -0,0 +1,22 @@
> +{ buildGoModule, fetchFromGitHub, lib, ... }:

```suggestion
{ buildGoModule, fetchFromGitHub, lib }:
```
