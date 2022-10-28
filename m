From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos: escape mount options
Date: Fri, 28 Oct 2022 13:52:51 +0000
Message-ID: <197254.c1295028414@nixpkgs.nixlore.dev>
In-Reply-To: <197254@nixpkgs.nixlore.dev>
References: <197254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197254#issuecomment-1295028414
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As explained in the commit message, a btrfs subvolume with a space in it could not be mounted before. An example of this would be `subvol=foo bar,noatime,discard=async`.

Do you think you could write a NixOS test for this (for both space and tab I guess)? I could probably provide a simple diff for one if you need. Otherwise I think this PR looks good
