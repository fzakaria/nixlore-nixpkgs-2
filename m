From: "BKSalman" <BKSalman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_davinci-resolve_17.4.3_=E2=86=92_18.1.4?=
Date: Mon, 19 Jun 2023 19:31:43 +0000
Message-ID: <238026.c1597664788@nixpkgs.nixlore.dev>
In-Reply-To: <238026@nixpkgs.nixlore.dev>
References: <238026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/238026#issuecomment-1597664788
X-GitHub-Login: BKSalman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@icodeforyou-dot-net Hello! :), I haven't managed to get the distrobox solution to work for some reason (probably because I was losing IQ at the time), but now I got it working by having a local derivation and use it as an overlay

here's the file https://gist.github.com/BKSalman/53dc4a4bd3eb3989f88ce25b66d82853
it uses a local davinci resolve zip file that you add with prefetch rather than downloading it

I took inpiration from other derivations as well, so it's not all me :)
