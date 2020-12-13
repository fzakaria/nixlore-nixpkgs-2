From: "meatcar" <meatcar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.sqlite-utils: depend on sqlite-fts4
Date: Sun, 13 Dec 2020 18:04:16 +0000
Message-ID: <104253.c744045469@nixpkgs.nixlore.dev>
In-Reply-To: <104253@nixpkgs.nixlore.dev>
References: <104253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104253#issuecomment-744045469
X-GitHub-Login: meatcar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see there was a merge conflict due to #105368 forcing the update to `sqlite-utils` 3.0 in b8c648802ce86535813787456a1ff321e767ca92 without adding the `sqlite-fts4` dependency. 

I've resolved the conflict, but for some reason there are two failing tests across all python versions, I'm investigating.
