From: "chivay" <chivay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tracking issue: by default packages aren't built with -fpie/ASLR support
Date: Mon, 06 Jan 2025 12:46:53 +0000
Message-ID: <205031.c2573042908@nixpkgs.nixlore.dev>
In-Reply-To: <205031@nixpkgs.nixlore.dev>
References: <205031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/205031#issuecomment-2573042908
X-GitHub-Login: chivay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only blocker I'm aware of is Golang toolchain. I'd have to respin the https://github.com/NixOS/nixpkgs/pull/344325. Once that is fixed we could give it a try.
