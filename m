From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] element-web: add wrapper
Date: Mon, 07 Nov 2022 19:07:06 +0000
Message-ID: <196885.rc1015797824@nixpkgs.nixlore.dev>
In-Reply-To: <196885.patch.ffefe17d31c8@nixpkgs.nixlore.dev>
References: <196885@nixpkgs.nixlore.dev> <196885.patch.ffefe17d31c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196885#discussion_r1015797824
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/element/element-web.nix b/pkgs/applications/networking/instant-messengers/element/element-web.nix
> @@ -18,73 +18,93 @@ let
>      disable_guests = true; # disable automatic guest account registration at matrix.org
>      piwik = false; # disable analytics

piwik is removed for quite some versions https://github.com/vector-im/element-web/commit/6c375748576f4e991f2ed638de119eb1611fa4b8
