From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pjsip: split outputs to reduce closure
Date: Mon, 03 Aug 2020 11:27:17 +0000
Message-ID: <94560.c667969570@nixpkgs.nixlore.dev>
In-Reply-To: <94560@nixpkgs.nixlore.dev>
References: <94560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94560#issuecomment-667969570
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> pjsip is compiled as a static library (why?)

Hmm, I guess the reason is due to their autoconf defaults. While wondering whether it'll benefit us to `--enable-shared` and `--disable-static` (along with splitting the outputs) I noticed it always builds the static libraries - meaning it'll be best to leave things as are. Thanks @danieldk .
