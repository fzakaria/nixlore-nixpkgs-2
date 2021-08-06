From: "luna-spirito" <luna-spirito@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: add smartcard support through opensc
Date: Fri, 06 Aug 2021 19:06:45 +0000
Message-ID: <132797.rc684448971@nixpkgs.nixlore.dev>
In-Reply-To: <132797.rc684440943@nixpkgs.nixlore.dev>
References: <132797@nixpkgs.nixlore.dev> <132797.rc684440943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132797#discussion_r684448971
X-GitHub-Login: luna-spirito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/wrapper.nix b/pkgs/applications/networking/browsers/firefox/wrapper.nix
> @@ -49,6 +49,7 @@ let
>        gssSupport = browser.gssSupport or false;
>        alsaSupport = browser.alsaSupport or false;
>        pipewireSupport = browser.pipewireSupport or false;
> +      useOpenscPkcs11 = cfg.useOpenscPkcs11 or false;

There are. For example, YubiKey. OpenSC, though, is the most often used.
