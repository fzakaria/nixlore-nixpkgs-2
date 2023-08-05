From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] gst_all_1.*,python3Packages.gst-python: 1.22.4 -> 1.22.5
Date: Sat, 05 Aug 2023 16:29:40 +0000
Message-ID: <245736.c1666548020@nixpkgs.nixlore.dev>
In-Reply-To: <245736@nixpkgs.nixlore.dev>
References: <245736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245736#issuecomment-1666548020
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Surprisingly, `(gst-plugins-good.override { qt5Support = true; })` broke:
https://hydra.nixos.org/build/229995395/nixlog/3/tail
