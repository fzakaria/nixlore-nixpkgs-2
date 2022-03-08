From: "Gcenx" <Gcenx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dxvk: init at 1.10
Date: Tue, 08 Mar 2022 16:17:11 +0000
Message-ID: <161522.rc821830729@nixpkgs.nixlore.dev>
In-Reply-To: <161522.rc821671693@nixpkgs.nixlore.dev>
References: <161522@nixpkgs.nixlore.dev> <161522.rc821671693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161522#discussion_r821830729
X-GitHub-Login: Gcenx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/dxvk/darwin-moltenvk-compat.patch b/pkgs/misc/dxvk/darwin-moltenvk-compat.patch
> @@ -0,0 +1,59 @@
> +Source: https://github.com/Gcenx/MoltenVK/commit/1f268bd45f6c928784d7cb90dedce382895f10ae

> > @reckenrode nobody should ever use the custom MoltenVK/DXVK with CrossOver as that would invalidate all support tickets.
> 
> They shouldn’t (and they definitely shouldn’t open support tickets if they do), but people are going to do it as CrossOver lags behind upstream Wine. Ideally, WoW64 would be good enough to use without needing CrossOver, but it’s not there yet.

CrossOver has always lagged behind upstream wine but with good reason. But you’d be surprised at the number of users who actually follow _guides_ then open invalid bug reports.

Hopefully we’ll have everything in place to push the Winehq macOS packages directly to Winehq by the time the WoW64 work is complete. As Gijs and myself (mostly me) end up spending countless hours simply fixing issues compiling libraries for i386, Gijs ends up spending most of there free time running regression tests.
