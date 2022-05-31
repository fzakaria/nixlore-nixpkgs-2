From: "Slabity" <Slabity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bcachefs-tools: fix PATH for mount script
Date: Tue, 31 May 2022 04:50:50 +0000
Message-ID: <175548.c1141665197@nixpkgs.nixlore.dev>
In-Reply-To: <175548@nixpkgs.nixlore.dev>
References: <175548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175548#issuecomment-1141665197
X-GitHub-Login: Slabity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think we should be using https://github.com/koverstreet/bcachefs-tools/tree/master/rust-src/mount instead, as NixOS supports Rust, and this is the recommended way to do things. And if we're going this far, we might as well change the bcachefs boot process to use it as well.

I agree, and I'm definitely willing to help test it if someone wants to modify the package to build it as well.

Until that's done, this will fix the current issue of being unable to mount a device using UUID via fstab/systemd-mount. Then I can finally avoid the issue of systemd being unable to parse multiple devices.
