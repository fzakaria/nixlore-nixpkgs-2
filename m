From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: added variant with Wayland support (Ozone flags)
Date: Tue, 16 Nov 2021 15:14:24 +0000
Message-ID: <142042.rc750375292@nixpkgs.nixlore.dev>
In-Reply-To: <142042.patch.692f8974d274@nixpkgs.nixlore.dev>
References: <142042@nixpkgs.nixlore.dev> <142042.patch.692f8974d274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142042#discussion_r750375292
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/signal-desktop/default.nix b/pkgs/applications/networking/instant-messengers/signal-desktop/default.nix
> @@ -10,6 +10,7 @@
>  , hunspellDicts, spellcheckerLanguage ? null # E.g. "de_DE"
>  # For a full list of available languages:
>  # $ cat pkgs/development/libraries/hunspell/dictionaries.nix | grep "dictFileName =" | awk '{ print $3 }'
> +, useWayland ? false

```suggestion
, withWayland ? false
```
