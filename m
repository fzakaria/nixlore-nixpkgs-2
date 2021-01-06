From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs 20.09 release is gone
Date: Wed, 06 Jan 2021 14:59:23 +0000
Message-ID: <108568.c755348274@nixpkgs.nixlore.dev>
In-Reply-To: <108568@nixpkgs.nixlore.dev>
References: <108568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108568#issuecomment-755348274
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Link to the IRC logs for some additional information (discussion starts around 13h):
https://logs.nix.samueldr.com/nixos-dev/2021-01-06

And this is the (likely incomplete) list of tags that got deleted ("backups/stdenv-ada@26758" was missing in my local clone):
https://gist.github.com/primeos/f1f4e99e96503388c64a109578640206

Restored tags:
https://paste.rs/465

There are two things about GitHub that really bother me regarding this incident:
- The tag deletions didn't appear in any logs (audit log, webhook events, org news feed)
- GitHub doesn't make it possible to protect tags (which could've/should've prevented this from happening)

And those limitations are already well known: https://github.com/isaacs/github/issues/1091
