From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pms: init at unstable-2022-11-12
Date: Fri, 16 Dec 2022 19:33:53 +0000
Message-ID: <205941.rc1051090797@nixpkgs.nixlore.dev>
In-Reply-To: <205941.patch.b5f1481e329e@nixpkgs.nixlore.dev>
References: <205941@nixpkgs.nixlore.dev> <205941.patch.b5f1481e329e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205941#discussion_r1051090797
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/pms/default.nix b/pkgs/applications/audio/pms/default.nix
> @@ -0,0 +1,22 @@
> +{ lib, fetchFromGitHub, buildGoModule }:
> +
> +buildGoModule rec {

```suggestion
buildGoModule {
```
