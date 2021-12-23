From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mmctl: init at 6.2.1
Date: Thu, 23 Dec 2021 03:13:05 +0000
Message-ID: <151779.rc774291198@nixpkgs.nixlore.dev>
In-Reply-To: <151779.patch.5cd968edbe3f@nixpkgs.nixlore.dev>
References: <151779@nixpkgs.nixlore.dev> <151779.patch.5cd968edbe3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151779#discussion_r774291198
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/mmctl/default.nix b/pkgs/tools/misc/mmctl/default.nix
> @@ -0,0 +1,24 @@
> +{ lib, pkgs, fetchFromGitHub, buildGoModule }:

```suggestion
{ lib, fetchFromGitHub, buildGoModule }:
```

pkgs is unused
