From: "m-bdf" <m-bdf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot: fix infinite timeout
Date: Thu, 01 Dec 2022 17:13:48 +0000
Message-ID: <201202.c1334092981@nixpkgs.nixlore.dev>
In-Reply-To: <201202@nixpkgs.nixlore.dev>
References: <201202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201202#issuecomment-1334092981
X-GitHub-Login: m-bdf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What I meant is that the timeout option is currently not *tested* in GRUB's test file, only *set* (and just assumed to be working).

Now, while I agree it would be nice (but not essential) to add `timeout=null` and `timeout=0` tests to both systemd-boot and GRUB, there is no model to take inspiration from, and I don't have time to dive into NixOS testing for now :)

So would you be ok with merging this? And if anyone wants to write those tests, they can open a new PR
