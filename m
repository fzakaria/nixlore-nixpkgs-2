From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pidgin: use system certificates to fix letsencrypt
Date: Fri, 29 Oct 2021 15:01:08 +0000
Message-ID: <143125.rc739310129@nixpkgs.nixlore.dev>
In-Reply-To: <143125.rc737828421@nixpkgs.nixlore.dev>
References: <143125@nixpkgs.nixlore.dev> <143125.rc737828421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143125#discussion_r739310129
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/pidgin/default.nix b/pkgs/applications/networking/instant-messengers/pidgin/default.nix
> @@ -10,6 +10,7 @@
>  , gnutls ? null
>  , libgcrypt ? null

Yes, better defer this to a different PR.  We probably don't want to backport those cleanups to 21.05, too.
