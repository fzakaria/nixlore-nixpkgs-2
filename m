From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/udisks2: add option mountOnMedia
Date: Fri, 10 Feb 2023 11:16:06 +0000
Message-ID: <153098.c1425653569@nixpkgs.nixlore.dev>
In-Reply-To: <153098@nixpkgs.nixlore.dev>
References: <153098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153098#issuecomment-1425653569
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That being said, I vote against this. 

No one will die if her 2tb external storage can't be mounted under `/media`.

Further, as stated by the patch, it is more complicated to manage `/media`.

Also, it doesn't separate the mount points per user.
