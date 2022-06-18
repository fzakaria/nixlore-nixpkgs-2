From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: migrate to -fno-common
Date: Sat, 18 Jun 2022 19:36:45 +0000
Message-ID: <110571.c1159546245@nixpkgs.nixlore.dev>
In-Reply-To: <110571@nixpkgs.nixlore.dev>
References: <110571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110571#issuecomment-1159546245
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All failing packages noticed on hydra are now fixed in `master` or `staging`. I'd like to do one extra run once `staging` trickles down into `master` to check if we have any extra darwin fallout: https://github.com/NixOS/nixpkgs/pull/177171

After that we'll be ready for merge.
