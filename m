From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/amazonImageZfs: init
Date: Thu, 17 Dec 2020 17:03:04 +0000
Message-ID: <106574.c747570165@nixpkgs.nixlore.dev>
In-Reply-To: <106574@nixpkgs.nixlore.dev>
References: <106574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106574#issuecomment-747570165
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nshalman and I talked about this PR this morning, and we decided to try making 2 disk images: one tiny one for a boot pool, and a second one for the root, to make zpool auto-expand work properly.
