From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CCache: system wide support
Date: Sat, 13 May 2023 14:07:49 +0000
Message-ID: <227940.c1546660889@nixpkgs.nixlore.dev>
In-Reply-To: <227940@nixpkgs.nixlore.dev>
References: <227940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227940#issuecomment-1546660889
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah sorry, forgot to get back to this! Thanks @trofi for answering!

@r-burns and I picked up maintenance when we realized that the package was left unmaintained, but we didn't originally setup the NixOS module (that's probably something I should re-familiarize myself with again 😅).

Like @trofi pointed out, we'd run into ccache bootstrap problems with system-wide support, but then again, I don't think the special handling would be _that_ complicated to setup, someone would just have to put the effort in. One possibility I could think of is that we could create a `pkgsCcache` set (a lot like `pkgsi686Linux` & `pkgsCross`) and continue using the ccache from `pkgs` for the `ccacheStdenv`.

It's not really a priority for me right now so I don't think I'll get to it soon, but it would be really nice to have something like this working eventually!!
