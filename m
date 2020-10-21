From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] gnuradio: rewrite
Date: Wed, 21 Oct 2020 07:25:06 +0000
Message-ID: <99685.c713367692@nixpkgs.nixlore.dev>
In-Reply-To: <99685@nixpkgs.nixlore.dev>
References: <99685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99685#issuecomment-713367692
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've had a slight misunderstanding regarding swig python deps which upstream explained to me in  https://github.com/gnuradio/gnuradio/pull/3874 . Now all patches are fetched with `fetchpatch` as they were accepted upstream:

- https://github.com/gnuradio/gnuradio/pull/3856
- https://github.com/gnuradio/gnuradio/pull/3839

A unnecessary patch was removed and gr-osmosdr and gqrx still build.
