From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Duplicate desktop items for prusa-slicer
Date: Tue, 23 Aug 2022 13:50:51 +0000
Message-ID: <187604.c1224106829@nixpkgs.nixlore.dev>
In-Reply-To: <187604@nixpkgs.nixlore.dev>
References: <187604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/187604#issuecomment-1224106829
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like we can drop our generated desktop items in favor of the defaults

https://github.com/prusa3d/PrusaSlicer/tree/master/src/platform/unix

They dont need patching either since it's not using absolute paths
