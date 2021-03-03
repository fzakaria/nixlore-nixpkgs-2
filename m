From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/amazonImageZfs: init
Date: Wed, 03 Mar 2021 15:46:43 +0000
Message-ID: <106574.c789811615@nixpkgs.nixlore.dev>
In-Reply-To: <106574@nixpkgs.nixlore.dev>
References: <106574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106574#issuecomment-789811615
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appears this is fat-allocated the disk images for ext4 now, but not zfs.
