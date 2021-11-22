From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tlclient: init at 4.12.0
Date: Mon, 22 Nov 2021 18:04:45 +0000
Message-ID: <106052.rc754519714@nixpkgs.nixlore.dev>
In-Reply-To: <106052.patch.ca9c13d1bf9d@nixpkgs.nixlore.dev>
References: <106052@nixpkgs.nixlore.dev> <106052.patch.ca9c13d1bf9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106052#discussion_r754519714
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/remote/tlclient/default.nix b/pkgs/applications/networking/remote/tlclient/default.nix
> @@ -0,0 +1,72 @@
> +{ lib
> +, stdenv
> +, fetchurl
> +, autoPatchelfHook
> +, copyDesktopItems
> +, makeDesktopItem
> +, alsaLib

```suggestion
, alsa-lib
```
