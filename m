From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] traefik-certs-dumper: init at 2.7.4
Date: Fri, 20 Aug 2021 22:21:09 +0000
Message-ID: <134428.rc693245266@nixpkgs.nixlore.dev>
In-Reply-To: <134428.patch.27638abf0a4a@nixpkgs.nixlore.dev>
References: <134428@nixpkgs.nixlore.dev> <134428.patch.27638abf0a4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134428#discussion_r693245266
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/traefik-certs-dumper/default.nix b/pkgs/tools/misc/traefik-certs-dumper/default.nix
> @@ -0,0 +1,22 @@
> +{ fetchFromGitHub, buildGoModule, lib }:
> +buildGoModule rec {

```suggestion
{ fetchFromGitHub, buildGoModule, lib }:

buildGoModule rec {
```
