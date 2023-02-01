From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv: Nix-driven bootstrap of gcc
Date: Wed, 01 Feb 2023 02:15:36 +0000
Message-ID: <209870.c1411352461@nixpkgs.nixlore.dev>
In-Reply-To: <209870@nixpkgs.nixlore.dev>
References: <209870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209870#issuecomment-1411352461
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see no guarantee that GCC 11+ can still be easily patched if it started depending on something else in glibc 2.28+ on x86_64-linux, or other platforms. This is a blocker for me, whereas this PR definitely LGTM before last night. Something like your #213738 is much better than what is done now.

Having said that, I think that a consensus between you and @trofi on what needs to be done should be reached.
