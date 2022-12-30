From: "huantianad" <huantianad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Apps launched by xdg-open can misbehave when called from FHS envs or wrapped programs
Date: Fri, 30 Dec 2022 02:02:25 +0000
Message-ID: <160923.c1367683046@nixpkgs.nixlore.dev>
In-Reply-To: <160923@nixpkgs.nixlore.dev>
References: <160923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160923#issuecomment-1367683046
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LunNova Is there a way to have `xdg-open` still support `file://` URIs when using `xdgOpenUsePortal = true`? I noticed `xdg-open` uses `org.freedesktop.portal.OpenURI.OpenURI` which explicitly doesn't support `file://` URIs, and that you also mentioned this in the upstream PR.

If there's no fix for this, it might be worth it to mention it in the option's description, since many applications rely on `file://` URIs.
