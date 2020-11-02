From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] angle-grinder: init at 0.15.0
Date: Mon, 02 Nov 2020 05:31:32 +0000
Message-ID: <101503.c720245645@nixpkgs.nixlore.dev>
In-Reply-To: <101503@nixpkgs.nixlore.dev>
References: <101503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101503#issuecomment-720245645
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems that agrind has a built in --self-update feature, which is a little bit messy in nix. If it's possible to disable, it would be nice to, otherwise we'll have to live with it being a bit weird.

Thanks for the review @endocrimes. It seems `--self-update` was made optional and then non-default. I'm expecting it to be in the next release.

see:
https://github.com/rcoh/angle-grinder/commit/81209f20aff8486d16b0bda9755d82b309b7bcd4
https://github.com/rcoh/angle-grinder/commit/f0422daa8eb4f2a00d5567d209c7a31b33240cd4
