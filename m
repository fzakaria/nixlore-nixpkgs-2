From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] node2nix: pull in patch to fix bin scripts with crlf line-endings
Date: Sun, 05 Mar 2023 15:38:36 +0000
Message-ID: <216728.c1455125538@nixpkgs.nixlore.dev>
In-Reply-To: <216728@nixpkgs.nixlore.dev>
References: <216728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216728#issuecomment-1455125538
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I may actually switch this to not use dos2unix, if I can, to avoid having to redo all of the import sites (I originally used it because it had script detection but now that this uses `isScript` it probably isn't necessary any longer)

See @marsam's review item at https://github.com/svanderburg/node2nix/pull/314#pullrequestreview-1324809223

I'll mark this as draft, and I plan to update this sometime today
