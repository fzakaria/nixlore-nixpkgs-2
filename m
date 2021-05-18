From: "YellowOnion" <YellowOnion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mesa 21.0: VAAPI recording broken
Date: Tue, 18 May 2021 08:28:10 +0000
Message-ID: <123446.c842968305@nixpkgs.nixlore.dev>
In-Reply-To: <123446@nixpkgs.nixlore.dev>
References: <123446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123446#issuecomment-842968305
X-GitHub-Login: YellowOnion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As for 21.0, the fix [is](https://gitlab.freedesktop.org/mesa/mesa/-/commit/759ce9f053edc) contained in upstream release >= 21.0.2 so e.g. PR #120325

Sadly a look at that thread, it's blocked because something broke, and they're not pushing it to 21.05, so this bug is going to exist until someone figures this out the regression, this patch is only one line of code, maybe it can be supplied as a patch until they get 21.0.3 working?

Is there a way to build a patched mesa without rebuilding my entire desktop stack? It's currently stupidly slow on my computer when doing a packageOverride.
