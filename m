From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: add 9p virtfs support on Darwin
Date: Fri, 19 Nov 2021 14:52:24 +0000
Message-ID: <122420.c974138203@nixpkgs.nixlore.dev>
In-Reply-To: <122420@nixpkgs.nixlore.dev>
References: <122420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122420#issuecomment-974138203
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @domenkozar yes, NACK from me. Nixpkgs is not the place to add 11 novel patches porting a feature to a new platform. This needs to go upstream. As I understand it, upstream is interested, and is [waiting](https://lore.kernel.org/qemu-devel/22395312.jNLmHM9Y7u@silver/) for a new version of the patchset to be sent to them with some changes. cc @willcohen

Note that we have plenty of such patches, for example around systemd.

Note 2, they only apply to macOS where users would really appreciate being able to run VM tests.
