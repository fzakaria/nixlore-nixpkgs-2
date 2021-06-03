From: "Keij0" <Keij0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tdesktop: 2.7.4 -> 2.7.5
Date: Thu, 03 Jun 2021 19:55:28 +0000
Message-ID: <125538.c854137107@nixpkgs.nixlore.dev>
In-Reply-To: <125538@nixpkgs.nixlore.dev>
References: <125538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125538#issuecomment-854137107
X-GitHub-Login: Keij0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that this is the source of our issue, seems our tdesktop build is linked to ffmpeg-4.4 [tg issue link](https://github.com/telegramdesktop/tdesktop/issues/16217)

[here's a patch from gentoo](https://github.com/gentoo/gentoo/commit/1c91884873968997be4b0c954169d04dc839f1db)

Thanks to a friend who uses guix for finding the issue

Maybe I should repost this in the original issue?
