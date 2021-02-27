From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add fetcher: fetchFromSourcehut
Date: Sat, 27 Feb 2021 18:37:46 +0000
Message-ID: <102225.r600183545@nixpkgs.nixlore.dev>
In-Reply-To: <102225@nixpkgs.nixlore.dev>
References: <102225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102225#pullrequestreview-600183545
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you'd add an appropriate section to the nixpkgs manual, that'd be great!

Overall I think this is worth it, for using `fetchzip` over `fetchgit` and the `.hg_archival.txt` deletion.
Also I think it's wise to leave out a `fetchFromGitHub`-style fallback to `fetchgit` (as has been done here)  because that fetcher is quite a mess in terms of internal logic.
