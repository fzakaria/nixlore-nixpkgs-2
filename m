From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rabtap: init at 1.38.2
Date: Fri, 19 May 2023 16:51:34 +0000
Message-ID: <230385.rc1199173491@nixpkgs.nixlore.dev>
In-Reply-To: <230385.patch.aefe5e2f335b@nixpkgs.nixlore.dev>
References: <230385@nixpkgs.nixlore.dev> <230385.patch.aefe5e2f335b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230385#discussion_r1199173491
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/rabtap/default.nix b/pkgs/tools/networking/rabtap/default.nix
> @@ -0,0 +1,20 @@
> +{ buildGoModule, fetchFromGitHub, lib }: buildGoModule rec {

```suggestion
{ buildGoModule, fetchFromGitHub, lib }:

buildGoModule rec {
```
