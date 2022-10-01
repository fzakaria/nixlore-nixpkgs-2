From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2022-09-15
Date: Sat, 01 Oct 2022 13:41:51 +0000
Message-ID: <191339.c1264369161@nixpkgs.nixlore.dev>
In-Reply-To: <191339@nixpkgs.nixlore.dev>
References: <191339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191339#issuecomment-1264369161
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pkgsi686Linux.python3Packages.bcrypt` [segfaults](https://hydra.nixos.org/build/192968257) during tests and consequently blocks many NixOS tests from running.  I can reproduce that locally, but i686 tests don't seem very important.
