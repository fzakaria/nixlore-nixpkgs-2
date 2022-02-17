From: "yuchangyuan" <yuchangyuan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] gnuradio: various updates
Date: Thu, 17 Feb 2022 12:36:32 +0000
Message-ID: <142557.c1042905969@nixpkgs.nixlore.dev>
In-Reply-To: <142557@nixpkgs.nixlore.dev>
References: <142557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142557#issuecomment-1042905969
X-GitHub-Login: yuchangyuan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for the patch @yuchangyuan . Did you also test building gnss-sdr 0.0.16 with gnuradio 3.10? Perhaps your patch along with an update can be cooked into #160121 .

I only test with gnss-sdr 0.0.16 & gnuradio 3.10, to build gnss-sdr with gnuradio 3.10,  osmosdr should be disabled due it can not build against gnuradio 3.10.
