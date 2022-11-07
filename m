From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] element-web: add wrapper
Date: Mon, 07 Nov 2022 19:21:18 +0000
Message-ID: <196885.rc1015812274@nixpkgs.nixlore.dev>
In-Reply-To: <196885.rc1015797824@nixpkgs.nixlore.dev>
References: <196885@nixpkgs.nixlore.dev> <196885.rc1015797824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196885#discussion_r1015812274
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/element/element-web.nix b/pkgs/applications/networking/instant-messengers/element/element-web.nix
> @@ -18,73 +18,93 @@ let
>      disable_guests = true; # disable automatic guest account registration at matrix.org
>      piwik = false; # disable analytics

#200073
