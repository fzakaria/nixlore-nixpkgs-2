From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] twitch-tui: init at 1.6.0
Date: Tue, 26 Jul 2022 03:03:52 +0000
Message-ID: <182403.rc929482649@nixpkgs.nixlore.dev>
In-Reply-To: <182403.patch.abde83f391ed@nixpkgs.nixlore.dev>
References: <182403@nixpkgs.nixlore.dev> <182403.patch.abde83f391ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182403#discussion_r929482649
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/twitch-tui/default.nix b/pkgs/applications/networking/instant-messengers/twitch-tui/default.nix
> @@ -0,0 +1,25 @@
> +{ openssl, lib, fetchFromGitHub, rustPlatform }:

```suggestion
{ lib, fetchFromGitHub, rustPlatform, pkg-config, openssl }:
```
