From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: add 9p virtfs support on Darwin
Date: Mon, 22 Nov 2021 21:02:37 +0000
Message-ID: <122420.c975915207@nixpkgs.nixlore.dev>
In-Reply-To: <122420@nixpkgs.nixlore.dev>
References: <122420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122420#issuecomment-975915207
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also for v3, it appears that https://github.com/NixOS/nixpkgs/pull/122420/files#diff-7c94b0143aff703395910829ec6d16591aa58e22220fc437971c3207c7662641R683-R881 probably no longer applies, given that https://www.qemu.org/download/#macos only requires that the most recent version of macOS be supported. 10.13 came out in 2017, so I think just builtin will be fine.
