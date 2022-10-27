From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_libxml2:_2.10.2_=E2=86=92_2.10.3?=
Date: Thu, 27 Oct 2022 06:24:25 +0000
Message-ID: <197973.c1293050621@nixpkgs.nixlore.dev>
In-Reply-To: <197973@nixpkgs.nixlore.dev>
References: <197973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197973#issuecomment-1293050621
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think it makes sense to have just a single mass-rebuild fix like this _merged_ to master.  I can imagine a staging-next iteration focused on security fixes only and thus requiring only little human work.  (and perhaps merge it before fully finished, especially not waiting for `*-darwin`)  Note: `master..staging-next` is empty right now.
