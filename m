From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5: update patches
Date: Mon, 19 Jun 2023 06:40:42 +0000
Message-ID: <234602.c1596597157@nixpkgs.nixlore.dev>
In-Reply-To: <234602@nixpkgs.nixlore.dev>
References: <234602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234602#issuecomment-1596597157
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now `qt5.qtbase` doesn't build.  Example log:
https://hydra.nixos.org/log/zkim821bnq1yhi0718v7jf4x4y0dlj2y-qtbase-5.15.7.drv
(I can reproduce that even when forcing single-core build.)
