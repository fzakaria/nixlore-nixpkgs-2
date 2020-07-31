From: "sugar700" <sugar700@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update GRUB to address recent CVE-2020-10713 BootHole security vulnerability (and more) - 29 Jul 2020
Date: Fri, 31 Jul 2020 08:01:03 +0000
Message-ID: <94224.c666991213@nixpkgs.nixlore.dev>
In-Reply-To: <94224@nixpkgs.nixlore.dev>
References: <94224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94224#issuecomment-666991213
X-GitHub-Login: sugar700
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, uh, https://bugzilla.redhat.com/show_bug.cgi?id=1861977. Considering NixOS doesn't support Secure Boot, we are better of not applying the patch at least in the current state. Not that it's useful anyway.
