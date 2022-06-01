From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bootstrap-tools in libidn2's closure
Date: Wed, 01 Jun 2022 09:29:44 +0000
Message-ID: <175693.c1143359580@nixpkgs.nixlore.dev>
In-Reply-To: <175693@nixpkgs.nixlore.dev>
References: <175693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175693#issuecomment-1143359580
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Proposed closure shrinking for `netdata` as https://github.com/NixOS/nixpkgs/pull/175719.

It does not fix underlying `libidn2.bin` reference. But at least it does not pull in too much.
