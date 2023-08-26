From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glog: disable broken test under clang
Date: Sat, 26 Aug 2023 17:46:25 +0000
Message-ID: <248537.c1694421207@nixpkgs.nixlore.dev>
In-Reply-To: <248537@nixpkgs.nixlore.dev>
References: <248537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248537#issuecomment-1694421207
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some of the tests crash on `*-darwin` now:
https://hydra.nixos.org/build/232481702/nixlog/2/tail
