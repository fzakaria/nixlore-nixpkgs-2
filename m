From: "aykevl" <aykevl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinygo: 0.26.0 -> 0.30.0
Date: Tue, 03 Oct 2023 20:53:40 +0000
Message-ID: <251527.r1656077340@nixpkgs.nixlore.dev>
In-Reply-To: <251527@nixpkgs.nixlore.dev>
References: <251527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251527#pullrequestreview-1656077340
X-GitHub-Login: aykevl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi all, I'm a maintainer of TinyGo :) I was working on updating the Nix package but then I discovered this PR.

Some review comments/questions inline.

One additional comment: avrgcc is no longer needed and can be removed. The avr-gcc and avr-libc dependencies have been removed a long time ago, and have been replaced by built-in equivalents (clang, picolibc).
