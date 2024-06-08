From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yandex-browser: 23.3.1.906-1 -> 23.5.1.754-1
Date: Sat, 08 Jun 2024 13:49:02 +0000
Message-ID: <237055.rc1632046991@nixpkgs.nixlore.dev>
In-Reply-To: <237055.rc1632039116@nixpkgs.nixlore.dev>
References: <237055@nixpkgs.nixlore.dev> <237055.rc1632039116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237055#discussion_r1632046991
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/yandex-browser/default.nix b/pkgs/applications/networking/browsers/yandex-browser/default.nix
> @@ -136,12 +136,5 @@ stdenv.mkDerivation rec {
> [...]
>      platforms = [ "x86_64-linux" ];
> -
> -    knownVulnerabilities = [
> -      ''
> -      Trusts a Russian government issued CA certificate for some websites.
> -      See https://habr.com/en/company/yandex/blog/655185/ (Russian) for details.
> -      ''
> -    ];

I do not think it has, I briefly checked and I find various mention that Yandex.Browser still support it out of the box ([example 1](https://mkb.ru/en/cert/win)).

I would in favor of re-introducing back the warning, at very least because they do not conform with the transparency requirements set by the public root certificate programs.
