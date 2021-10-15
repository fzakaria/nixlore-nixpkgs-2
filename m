From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [staging regression] python3Packages.afdko: build failure:
Date: Fri, 15 Oct 2021 07:00:22 +0000
Message-ID: <141423.c944049445@nixpkgs.nixlore.dev>
In-Reply-To: <141423@nixpkgs.nixlore.dev>
References: <141423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141423#issuecomment-944049445
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aha, merging https://github.com/NixOS/nixpkgs/pull/140650 itself into staging did not fix the failing tests of `afdko`, but reverting https://github.com/NixOS/nixpkgs/commit/3cb48a9e4f42aa911b4d4f3e02d6b7e03688b855 did the trick.

Thank you!
