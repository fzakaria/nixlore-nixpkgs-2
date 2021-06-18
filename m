From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bluez: 5.58 -> 5.59
Date: Fri, 18 Jun 2021 00:02:23 +0000
Message-ID: <127183.c863635246@nixpkgs.nixlore.dev>
In-Reply-To: <127183@nixpkgs.nixlore.dev>
References: <127183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127183#issuecomment-863635246
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have an opinion either way, just kinda curious - is there any particular reason why we do not use `--enable-external-ell` for `bluez`, the way we do for `ofono` and `iwd`? All 3 include `ell` in their distribution tarballs (though we do fetch the other two from git), so either possibility seems equally good.

Sorry if this is derailing a bit, genuinely just interested.

(I can also appreciate if the answer is just "inconsistencies naturally emerge in any large project" 😅)
