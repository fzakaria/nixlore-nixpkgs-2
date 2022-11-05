From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signald: 0.19.1 -> 0.23.0
Date: Sat, 05 Nov 2022 23:37:08 +0000
Message-ID: <198121.c1304666366@nixpkgs.nixlore.dev>
In-Reply-To: <198121@nixpkgs.nixlore.dev>
References: <198121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198121#issuecomment-1304666366
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Building the branch of this PR works fine, I got the mismatch when running nixpkgs-review :)

Ok... which attribute path exactly failed? Can you give me a command, please?

> Edit: When I build the PR branch first and then try nixpkgs-review, it works fine, I guess that’s because the hash with the (incorrect) hash is already in my store now.

Yes. You can remove it again with either `nix-collect-garbage` or `nix-store --delete`.
