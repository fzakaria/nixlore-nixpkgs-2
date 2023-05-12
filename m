From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.requests: 2.28.2 -> 2.29.0
Date: Fri, 12 May 2023 08:40:22 +0000
Message-ID: <229765.c1545389718@nixpkgs.nixlore.dev>
In-Reply-To: <229765@nixpkgs.nixlore.dev>
References: <229765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229765#issuecomment-1545389718
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

_Sigh_, this update broke `python3Packages.cachecontrol` and consequently about a hundred failed builds is reported currently.  Log: https://hydra.nixos.org/build/219526843/nixlog/1/tail

/cc #231026
We are (and were) in a period with "breaking changes" disallowed, though honestly python stuff seems often bad in predicting backward (in)compatibility, e.g. I wouldn't expect issues from this upstream changelog.
