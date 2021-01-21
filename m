From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GCC Cross Compiler Strip
Date: Thu, 21 Jan 2021 22:20:56 +0000
Message-ID: <109295.c764978735@nixpkgs.nixlore.dev>
In-Reply-To: <109295@nixpkgs.nixlore.dev>
References: <109295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109295#issuecomment-764978735
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah! So I can definitely merge https://github.com/NixOS/nixpkgs/pull/108060, but you're right that it doesn't actually strip true cross-compilation.

@Ericson2314 originally introduced the TARGET_STRIP & STRIP distinction. It's possible we can just set "stripped" always to true, but I would want to make sure we aren't running "strip" on the wrong things.
