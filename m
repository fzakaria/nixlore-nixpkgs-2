From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2023-06-11
Date: Thu, 15 Jun 2023 05:50:25 +0000
Message-ID: <237233.c1592409206@nixpkgs.nixlore.dev>
In-Reply-To: <237233@nixpkgs.nixlore.dev>
References: <237233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237233#issuecomment-1592409206
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] `python311Packages.yarl` started to fail some tests (reproducibly).  On all four platforms but not with python 3.10.  Report says this blocks a few thousand builds; I noticed no obviously related change on `master..staging-next`.  /cc maintainer @dotlambda
  https://hydra.nixos.org/build/224065833/nixlog/2/tail
  
  Oh, some IP-address dependency thing probably.  Here's another case in a different package:
  https://hydra.nixos.org/build/224030274/nixlog/3/tail
