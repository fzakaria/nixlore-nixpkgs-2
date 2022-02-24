From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/13]_libxml2:_2.9.12_=E2=86=92_2.9.13?=
Date: Thu, 24 Feb 2022 08:32:12 +0000
Message-ID: <161071.c1049610728@nixpkgs.nixlore.dev>
In-Reply-To: <161071@nixpkgs.nixlore.dev>
References: <161071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161071#issuecomment-1049610728
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The libxslt update broke some libvirt docs; I don't know who's at fault but just reverting the libxslt changes from this PR fixed the build for me.  https://hydra.nixos.org/log/vmjxsi83lp9xp4dacgvr4f0f2fd2sklg-libvirt-7.10.0.drv
