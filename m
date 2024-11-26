From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-boot rewrites all boot files on every rebuild.
Date: Tue, 26 Nov 2024 14:11:54 +0000
Message-ID: <226168.c2500907689@nixpkgs.nixlore.dev>
In-Reply-To: <226168@nixpkgs.nixlore.dev>
References: <226168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226168#issuecomment-2500907689
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The _correct_ thing to do here is to migrate to `systemd-stub` and use its "Companion Files" feature. But that's a whole other endeavor.

I'd love to learn more! Here's the links that I found describing the feature.

- [`systemd-stub`](https://www.freedesktop.org/software/systemd/man/latest/systemd-stub.html)
- ["Companion Files" section](https://www.freedesktop.org/software/systemd/man/latest/systemd-stub.html#Companion%20Files)

In short, would the move be to place everything from a generation in these drop-in directories, sharing nothing?
