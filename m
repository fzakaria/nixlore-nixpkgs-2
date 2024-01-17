From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: 2.38-23 -> 2.38-27
Date: Wed, 17 Jan 2024 10:14:16 +0000
Message-ID: <258972.rc1455158740@nixpkgs.nixlore.dev>
In-Reply-To: <258972.rc1454962456@nixpkgs.nixlore.dev>
References: <258972@nixpkgs.nixlore.dev> <258972.rc1454962456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258972#discussion_r1455158740
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glibc/2.38-master.patch.gz b/pkgs/development/libraries/glibc/2.38-master.patch.gz

Don't people always download the Nixpkgs repo compressed in some way, though?  If you do a git clone, you get compressed packs.  If you download a channel, you get a tar.xz.  If you download from GitHub, you get a zip or a tar.gz or whatever.  I'd expect this file being a .gz to make the compressed size of Nixpkgs as a whole slightly _worse_, because now it's opaque to the compressor and can't be deduplicated with other similar files.
