From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: 7.2.0 -> 8.0.0
Date: Mon, 20 Mar 2023 15:58:44 +0000
Message-ID: <221547.c1476502319@nixpkgs.nixlore.dev>
In-Reply-To: <221547@nixpkgs.nixlore.dev>
References: <221547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221547#issuecomment-1476502319
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alyssais Given that 10.13 is now 5+ years old and that SDK bump has ended up being a lot harder than anyone anticipated, I'm wondering if maybe it's time for QEMU to adopt the impure 11.0 sdk. The list of things that this derivation is having to patch out seems like it's growing. Happy to rebase but just wanted to bring this up as a suggestion first.
