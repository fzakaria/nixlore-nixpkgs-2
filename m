From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thunderbird, thunderbird-bin: fix desktop item
Date: Sun, 30 Oct 2022 11:39:11 +0000
Message-ID: <198608.rc1008838584@nixpkgs.nixlore.dev>
In-Reply-To: <198608.patch.aaa9a95e0215@nixpkgs.nixlore.dev>
References: <198608@nixpkgs.nixlore.dev> <198608.patch.aaa9a95e0215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198608#discussion_r1008838584
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/wrapper.nix b/pkgs/applications/networking/browsers/firefox/wrapper.nix
> @@ -166,38 +166,70 @@ let
> [...]
> +              mimeTypes = [
> +                "text/html"
> +                "text/xml"
> +                "application/xhtml+xml"
> +                "application/vnd.mozilla.xul+xml"
> +                "x-scheme-handler/http"
> +                "x-scheme-handler/https"
> +                "x-scheme-handler/ftp"

This is unrelated but Firefox no longer supports FTP: https://blog.mozilla.org/addons/2021/04/15/built-in-ftp-implementation-to-be-removed-in-firefox-90/
