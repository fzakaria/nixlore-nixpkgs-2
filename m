From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] setup.sh: use six `X` characters in `mktemp` invocation
Date: Thu, 23 Jun 2022 04:43:20 +0000
Message-ID: <178626.c1163921625@nixpkgs.nixlore.dev>
In-Reply-To: <178626@nixpkgs.nixlore.dev>
References: <178626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178626#issuecomment-1163921625
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://refspecs.linuxbase.org/LSB_3.1.0/LSB-Core-generic/LSB-Core-generic/mktemp.html

> The template should have at least six trailing 'X' characters. These characters are replaced with characters from the portable filename character set in order to generate a unique name.

Looks good to me. I like that stdenv is made to be very portable, that will make porting easier if some other shell is used in the future.
