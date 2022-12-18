From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] salt: fix runtime error on darwin
Date: Sun, 18 Dec 2022 19:04:45 +0000
Message-ID: <205142.c1356855364@nixpkgs.nixlore.dev>
In-Reply-To: <205142@nixpkgs.nixlore.dev>
References: <205142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205142#issuecomment-1356855364
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, didn't think of this until just after I hit the merge button, but for the next bump, could a version test be added so we can be sure it doesn't fail to run on any particular platform in the future? Can't hurt, assuming it always tries to load the libraries it needs even if just trying to print the version.
