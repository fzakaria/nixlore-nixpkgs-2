From: "chaoticryptidz" <chaoticryptidz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] roc-toolkit: add sox support
Date: Wed, 04 Jan 2023 18:01:21 +0000
Message-ID: <156892.c1371248829@nixpkgs.nixlore.dev>
In-Reply-To: <156892@nixpkgs.nixlore.dev>
References: <156892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156892#issuecomment-1371248829
X-GitHub-Login: chaoticryptidz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sox is required for using roc-send with any input source other than pluseaudio, for example it can be used to send audio from arecord or mpd pipe output or just playing a mp3 file, unless you are using pulseaudio systemwide or on a desktop then you practically need sox support for it to broadcast anything elseOn 4 Jan 2023, at 5:52 pm, ribosomerocker ***@***.***> wrote:﻿
I can't speak for @chaoticryptidz, but if you do roc-send -L to list drivers right now:
% roc-send -L
supported device drivers:
  pulse

supported file drivers:

this will probably add a source other than pulse, then. but as i said, i'm not really sure what they meant

—Reply to this email directly, view it on GitHub, or unsubscribe.You are receiving this because you were mentioned.Message ID: ***@***.***>
