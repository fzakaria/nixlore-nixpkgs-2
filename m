From: "arjan-s" <arjan-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qtile: add more options to NixOS module and expose unwrapped package
Date: Sat, 18 Mar 2023 07:38:29 +0000
Message-ID: <220450.c1474761988@nixpkgs.nixlore.dev>
In-Reply-To: <220450@nixpkgs.nixlore.dev>
References: <220450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220450#issuecomment-1474761988
X-GitHub-Login: arjan-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, that's really weird. I've actively monitored the PRs to make sure `pywlroots` wasn't upgraded to 0.16 before Qtile, because [they aren't compatible yet](https://github.com/qtile/qtile/pull/3985). There hasn't been a PR upgrading `pywlroots` as far as I can see, but somehow it happened anyway. :(

I don't know what to do now. Perhaps introducing `pywlroots_0_15` like there is a `wlroots_0_15`?
