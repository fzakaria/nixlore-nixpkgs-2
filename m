From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ardour: 6.9 -> 7.1
Date: Tue, 18 Oct 2022 22:50:53 +0000
Message-ID: <196290.rc998779297@nixpkgs.nixlore.dev>
In-Reply-To: <196290@nixpkgs.nixlore.dev>
References: <196290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196290#discussion_r998779297
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/ardour/ardour6.nix b/pkgs/applications/audio/ardour/ardour6.nix
> @@ -0,0 +1,190 @@
> +{ lib, stdenv

```suggestion
{ lib
, stdenv
```
Doing it like you did was just an accident from a treewide change.
