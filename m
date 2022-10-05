From: "herberteuler" <herberteuler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sil-q: use .sil-q to avoid clashing with sil's data
Date: Wed, 05 Oct 2022 11:15:27 +0000
Message-ID: <194204.c1268294289@nixpkgs.nixlore.dev>
In-Reply-To: <194204@nixpkgs.nixlore.dev>
References: <194204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194204#issuecomment-1268294289
X-GitHub-Login: herberteuler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the game data putting together might be okay as long as the other `lib` files are compatible in both games, and the character names are unique for each game.  This may not always be the case, and in such cases separating the data files are better than mixing them together.

Saved games "gone" may not be as serious as it is looking like, for example, one can easily restore one's games with `mv ~/.sil ~/.sil-q` in the most simple case.
