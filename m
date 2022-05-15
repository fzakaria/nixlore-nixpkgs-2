From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: failure: nixos.tests.boot.biosUsb: keeps booting after USB transfer failure
Date: Sun, 15 May 2022 12:03:43 +0000
Message-ID: <172922.c1126923495@nixpkgs.nixlore.dev>
In-Reply-To: <172922@nixpkgs.nixlore.dev>
References: <172922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172922#issuecomment-1126923495
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm surprised it tries to boot even though the USB transfer failed, though - is that impossible to detect?

hmm, or perhaps it recovered from that failure, but there was another undetected corruption caused by the same bug. let's close this.
