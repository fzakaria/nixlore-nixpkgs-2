From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clipboard sync broken with both `xpra` and `xrdp`
Date: Sun, 28 Jan 2024 10:12:17 +0000
Message-ID: <250533.c1913543145@nixpkgs.nixlore.dev>
In-Reply-To: <250533@nixpkgs.nixlore.dev>
References: <250533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250533#issuecomment-1913543145
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> environment.etc = {
>   "xrdp/sesman.ini".source = "${config.services.xrdp.confDir}/sesman.ini";
> };

This works for the session, after the login. Did you manage to get copy/paste working in the login screen?
