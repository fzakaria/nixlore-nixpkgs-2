From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] voms: init at 2021-05-04, xrootd: add voms support
Date: Thu, 03 Mar 2022 17:47:09 +0000
Message-ID: <161732.c1058317243@nixpkgs.nixlore.dev>
In-Reply-To: <161732@nixpkgs.nixlore.dev>
References: <161732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161732#issuecomment-1058317243
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update: The error comes from `xrootd`, and can be reproduced by running `xrdcp -vd 3` against a `root://` URL on LXPLUS.

It complains in the debug message that `libXrdSec-5.so` is missing, whereas the outpath of `xrootd.out` is already presented.
