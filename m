From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: umockdev: more tests broken
Date: Tue, 22 Dec 2020 22:22:42 +0000
Message-ID: <107420.c749806569@nixpkgs.nixlore.dev>
In-Reply-To: <107420@nixpkgs.nixlore.dev>
References: <107420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107420#issuecomment-749806569
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I saw your recent PR. The package currently has no maintainer.

@abbradar might be the more appropriate person to ping ;-)

I bisected this failure to `[24342209d4011e4ca2d68c1507403d7f3cdd5607] libusb1: 1.0.23 -> 1.0.24`.
