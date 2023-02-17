From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] embree, openimagedenoise: Fix build failure due to TBB split
Date: Fri, 17 Feb 2023 19:49:42 +0000
Message-ID: <216844.c1435156401@nixpkgs.nixlore.dev>
In-Reply-To: <216844@nixpkgs.nixlore.dev>
References: <216844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216844#issuecomment-1435156401
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MultisampledNight @davidak It turns out that openimagedenoise can be fixed by the exact same flags. I added a commit to fix openimagedenoise as well. That should resolve all breakage due to #212787

@davidak the reason your change didn't work was that you used `TBB_ROOT_DIR` (vs `TBB_ROOT`)
