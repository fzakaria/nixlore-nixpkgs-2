From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: add enableParallelBuilding's to bootstrap packages so hashes stay the same
Date: Sun, 15 May 2022 20:48:57 +0000
Message-ID: <172962.c1127025624@nixpkgs.nixlore.dev>
In-Reply-To: <172962@nixpkgs.nixlore.dev>
References: <172962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172962#issuecomment-1127025624
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sounds good to me, but I think @SuperSandro2000 was removing / suggesting to remove these when a builder that enabled it by default (e.g. indeed cmake or meson) was used. So not sure if we should reintroduce them again. Adding for bootstrap packages is a good idea in general though.
