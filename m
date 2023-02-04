From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] systemd: backport tpm fixes
Date: Sat, 04 Feb 2023 09:57:14 +0000
Message-ID: <214383.c1416712120@nixpkgs.nixlore.dev>
In-Reply-To: <214383@nixpkgs.nixlore.dev>
References: <214383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214383#issuecomment-1416712120
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I mean, we could reflow this patch manually to make sure, and see if it still regresses. Or peek at the patched file during build, by inserting a `cat` in the build commands...
