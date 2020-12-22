From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.apecs-physics: fix build on darwin
Date: Tue, 22 Dec 2020 13:01:20 +0000
Message-ID: <107395.c749528703@nixpkgs.nixlore.dev>
In-Reply-To: <107395@nixpkgs.nixlore.dev>
References: <107395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107395#issuecomment-749528703
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, this is done automatically during the next haskellPackage update. The [process is described here](https://www.youtube.com/watch?v=KLhkAEk8I20). To test the change, you'll have to checkout the branch, build and set NIXPKGS_ALLOW_BROKEN=1 temporarily.
