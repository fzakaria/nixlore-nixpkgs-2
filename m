From: "NorfairKing" <NorfairKing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] RFC: Disk quota module
Date: Fri, 29 Apr 2022 11:34:06 +0000
Message-ID: <166575.c1113200025@nixpkgs.nixlore.dev>
In-Reply-To: <166575@nixpkgs.nixlore.dev>
References: <166575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166575#issuecomment-1113200025
X-GitHub-Login: NorfairKing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having thought about this a bit more,  I'm happy to close this PR for now, until we've had a bit more experience with quotas internally.
This topic is deeper than expected so we'll want to think it through further.
For example:
* I have no clue where and quotas are enforced
* I have no idea about the performance implications of quotas. If the enforcement happens during `write` syscalls then I can imagine there are performance implications.
* I have no idea how quotas interact with network filesystems or encrypted volumes.
* I have no idea how quotas and their setup interact with the mount order of filesystems.
