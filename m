From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] php: post-release spring cleaning and upgrade to 8.0 as default
Date: Thu, 03 Jun 2021 17:23:11 +0000
Message-ID: <125500.rc644990454@nixpkgs.nixlore.dev>
In-Reply-To: <125500.rc644972766@nixpkgs.nixlore.dev>
References: <125500@nixpkgs.nixlore.dev> <125500.rc644972766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125500#discussion_r644990454
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/unit/default.nix b/pkgs/servers/http/unit/default.nix
> @@ -2,7 +2,6 @@
>  , pcre2
>  , withPython2 ? false, python2
>  , withPython3 ? true, python3, ncurses
> -, withPHP73 ? false, php73

I've just added it and adjusted the tests as a separate commit :slightly_smiling_face:
