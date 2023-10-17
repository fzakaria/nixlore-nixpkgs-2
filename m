From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Occasional `pkgs/by-name` checkout failure
Date: Tue, 17 Oct 2023 19:26:13 +0000
Message-ID: <256756.c1767029890@nixpkgs.nixlore.dev>
In-Reply-To: <256756@nixpkgs.nixlore.dev>
References: <256756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256756#issuecomment-1767029890
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like it's not just merge conflicts that can cause this: https://github.com/NixOS/nixpkgs/actions/runs/6548548919/job/17783482639?pr=261650

The corresponding PR definitely doesn't have a merge conflict: https://github.com/NixOS/nixpkgs/pull/261650

@Artturin opened https://github.com/NixOS/nixpkgs/pull/261693 to hopefully see what's going on in the future. I'll open this issue again for now
