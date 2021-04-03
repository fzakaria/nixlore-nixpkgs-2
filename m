From: "eduardosm" <eduardosm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnuradio3_8: 3.8.2.0 -> 3.8.3.0
Date: Sat, 03 Apr 2021 12:36:25 +0000
Message-ID: <118347.c812859755@nixpkgs.nixlore.dev>
In-Reply-To: <118347@nixpkgs.nixlore.dev>
References: <118347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118347#issuecomment-812859755
X-GitHub-Login: eduardosm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed by adding `-DLIBCODEC2_FOUND=TRUE` and `-DLIBGSM_FOUND=TRUE`. Maybe this will work for gr3.9 too.
