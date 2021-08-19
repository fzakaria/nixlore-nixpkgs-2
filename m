From: "frogamic" <frogamic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] v4l2loopback: unstable-2020-04-22 -> unstable-2021-07-13, add bin output with utils
Date: Thu, 19 Aug 2021 12:22:14 +0000
Message-ID: <134311.c901869653@nixpkgs.nixlore.dev>
In-Reply-To: <134311@nixpkgs.nixlore.dev>
References: <134311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134311#issuecomment-901869653
X-GitHub-Login: frogamic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe this has broken v4l2loopback, the output folder now only includes a bin folder with the `v4l2loopback-ctl` binary but no kernel module.
