From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qdmr: init at 0.11.2, added janik as maintainer
Date: Sun, 15 Jan 2023 15:13:48 +0000
Message-ID: <209733.rc1070620384@nixpkgs.nixlore.dev>
In-Reply-To: <209733.patch.d0c759feae0e@nixpkgs.nixlore.dev>
References: <209733@nixpkgs.nixlore.dev> <209733.patch.d0c759feae0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209733#discussion_r1070620384
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/qdmr/default.nix b/pkgs/applications/radio/qdmr/default.nix
> @@ -0,0 +1,70 @@
> +{
> +  lib,
> +  stdenv,
> +  fetchFromGitHub,
> +  makeDesktopItem,

You forgot this:

```suggestion
  copyDesktopItems,
  makeDesktopItem,
```

P.S.: have you tried to test it before upload? Sometimes the local env is a bit heisenbuggy.
