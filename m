From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: completely remove types.loaOf
Date: Tue, 01 Sep 2020 13:10:05 +0000
Message-ID: <96042.c684840822@nixpkgs.nixlore.dev>
In-Reply-To: <96042@nixpkgs.nixlore.dev>
References: <96042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96042#issuecomment-684840822
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I think I get it. It's because `loaOf` uses `<name?>` as a placeholder.
Yes, it seems no other type does this and the manual builds, so it should be safe to remove.
