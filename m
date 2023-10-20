From: "the-furry-hubofeverything" <the-furry-hubofeverything@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] blender: implement multiple versions, move to fetchFromGitea
Date: Fri, 20 Oct 2023 06:26:17 +0000
Message-ID: <257780.c1772157325@nixpkgs.nixlore.dev>
In-Reply-To: <257780@nixpkgs.nixlore.dev>
References: <257780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257780#issuecomment-1772157325
X-GitHub-Login: the-furry-hubofeverything
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated blender_3_6 to 3.6.5, blender_3_3 to 3.3.12

Update - When I did this update, nurl wasn't working and I didn't know why, so I manually prefetched the hashes. I forgot to patch the addon when I was doing it so that's why it's different. At least now I know [why](https://github.com/nix-community/nurl/pull/220) it was borked.
