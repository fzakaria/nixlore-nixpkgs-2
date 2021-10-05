From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ec2-metadata-mock: init at 1.9.2
Date: Tue, 05 Oct 2021 15:05:17 +0000
Message-ID: <140589.rc722336822@nixpkgs.nixlore.dev>
In-Reply-To: <140589.patch.f12fcc782df1@nixpkgs.nixlore.dev>
References: <140589@nixpkgs.nixlore.dev> <140589.patch.f12fcc782df1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140589#discussion_r722336822
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ec2-metadata-mock/default.nix b/pkgs/development/tools/ec2-metadata-mock/default.nix
> @@ -0,0 +1,26 @@
> +{ lib, buildGoModule, fetchFromGitHub }:
> +buildGoModule rec {

```suggestion
{ lib, buildGoModule, fetchFromGitHub }:

buildGoModule rec {
```
