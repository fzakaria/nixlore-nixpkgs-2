From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Xserver fails to start with fonts.fontDir.enable = true;
Date: Wed, 21 Oct 2020 11:57:18 +0000
Message-ID: <101196.c713516383@nixpkgs.nixlore.dev>
In-Reply-To: <101196@nixpkgs.nixlore.dev>
References: <101196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101196#issuecomment-713516383
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't test right now, but the `enableDefaultFonts = false;` is suspicious. Does it happen if you leave that to `true`?
