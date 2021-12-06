From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claws-mail: remove claws-mail-gtk2 version
Date: Mon, 06 Dec 2021 10:00:55 +0000
Message-ID: <148783.c986618193@nixpkgs.nixlore.dev>
In-Reply-To: <148783@nixpkgs.nixlore.dev>
References: <148783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148783#issuecomment-986618193
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ajs124: I recall the following, adding to @Artturin's comment:

- First, the then experimental GTK+ 3 version of Claws Mail 3.17.5 was
  added as its own derivation; b0d9764c721c3f998f685e87eaec2fc70e2778fb.
- Those two packages then both received updates, but of different
  quality, and started to diverged.
- Thus, the two packages were merged in
    - 553ad198c2005468a024e554776efd5587999261,
    - bf925400978d361e62f9d5210a6e5d620d2be050,
    - c2349bf052456733017396696286627fd061a800, and
    - e37e954d71350c1356ce381abcc7861391ff342b.
- With the [double release](https://claws-mail.org/NEWS) of Claws Mail
  3.18.0 and the first version of the GTK+ 3 branch, Claws Mail 4.0.0,
  the former experimental `claws-mail-gtk3` package became `claws-mail`,
  while the other branch became `claws-mail-gtk2`;
  26f52bf6b5d32ebdfc799a6cefc0c1d37700b67.

Maybe we should have dropped the old version right away when 4.0.0 was
released, since it probably is not used anyway. Imho, now is the second
best time to clean it up a bit again.
