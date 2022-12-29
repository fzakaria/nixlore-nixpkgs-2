From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs: allow overriding version argument
Date: Thu, 29 Dec 2022 04:40:41 +0000
Message-ID: <208079.rc1058724288@nixpkgs.nixlore.dev>
In-Reply-To: <208079.patch.bbec83068950@nixpkgs.nixlore.dev>
References: <208079@nixpkgs.nixlore.dev> <208079.patch.bbec83068950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208079#discussion_r1058724288
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/generic.nix b/pkgs/applications/editors/emacs/generic.nix
> @@ -33,6 +33,7 @@
>  , srcRepo ? true, autoreconfHook ? null, texinfo ? null
>  , siteStart ? ./site-start.el
>  , nativeComp ? true
> +, version ? version

What is your idea here?
