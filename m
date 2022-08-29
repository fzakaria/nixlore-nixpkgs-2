From: "bew" <bew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rofi-wayland-unwrapped: 1.7.3+wayland1 -> 1.7.5+wayland1
Date: Mon, 29 Aug 2022 07:20:42 +0000
Message-ID: <188723.r1088179008@nixpkgs.nixlore.dev>
In-Reply-To: <188723@nixpkgs.nixlore.dev>
References: <188723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188723#pullrequestreview-1088179008
X-GitHub-Login: bew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks little bot, I already tried to test this and failed to run it on the reference Wayland compositor (weston).
Rofi-wayland is using deprecated APIs.

I want to block this update, and wait for the API update.
I've opened an issue upstream about this:
https://github.com/lbonn/rofi/issues/55
