From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bzip2: fix hardcoded version
Date: Sat, 16 Jul 2022 09:54:08 +0000
Message-ID: <181708.c1186136670@nixpkgs.nixlore.dev>
In-Reply-To: <181708@nixpkgs.nixlore.dev>
References: <181708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181708#issuecomment-1186136670
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Their master branch](https://gitlab.com/bzip2/bzip2/-/tree/master) has support for cmake and meson (at a quick glance).  These might complicate our bootstrapping, but maybe we'll need either during bootstrapping sooner or later anyway.

EDIT: to be clear, I don't feel like digging into that myself anytime soon.
