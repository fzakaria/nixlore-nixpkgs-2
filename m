From: "lunik1" <lunik1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/snapraid: init
Date: Mon, 21 Jun 2021 12:49:10 +0000
Message-ID: <127245.c865005728@nixpkgs.nixlore.dev>
In-Reply-To: <127245@nixpkgs.nixlore.dev>
References: <127245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127245#issuecomment-865005728
X-GitHub-Login: lunik1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm ok what seems to be happening here is that if `ReadWritePaths` specifies a path to a file you can read and write to it, but not delete it. This requires write access to the directory above. Looking into a fix.
