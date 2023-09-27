From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: diffoscope broken by coreboot-utils 4.21 upgrade
Date: Wed, 27 Sep 2023 11:02:48 +0000
Message-ID: <256896.c1737177383@nixpkgs.nixlore.dev>
In-Reply-To: <256896@nixpkgs.nixlore.dev>
References: <256896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256896#issuecomment-1737177383
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diffoscope has opened https://salsa.debian.org/reproducible-builds/diffoscope/-/issues/352 for this which links here.

I have opened https://github.com/NixOS/nixpkgs/pull/257635 which disables the tests as suggested by @delroth and I agree that this is a good way forward for now.
If my PR gets merged I'd still suggest leaving this issue open until it's fixed and the cbfs tests run again, but closing it would also be fine with me.
