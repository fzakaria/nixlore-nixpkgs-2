From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pihole: init at various
Date: Sun, 09 Jul 2023 15:16:12 +0000
Message-ID: <224881.rc1257500117@nixpkgs.nixlore.dev>
In-Reply-To: <224881@nixpkgs.nixlore.dev>
References: <224881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224881#discussion_r1257500117
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/pihole-adminlte/default.nix b/pkgs/servers/pihole-adminlte/default.nix
> @@ -0,0 +1,54 @@
> +{ stdenv, lib, fetchFromGitHub, php, pihole, pihole-ftl, procps, ... }:

```suggestion
{ stdenv, lib, fetchFromGitHub, php, pihole, pihole-ftl, procps }:
```
