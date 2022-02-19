From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] steam: many fixes
Date: Sat, 19 Feb 2022 06:36:39 +0000
Message-ID: <157907.c1045885184@nixpkgs.nixlore.dev>
In-Reply-To: <157907@nixpkgs.nixlore.dev>
References: <157907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157907#issuecomment-1045885184
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @ckiee How do you revert the PR?

Well, I have a [branch](https://github.com/NixOS/nixpkgs/compare/master...ckiee:private) for little things like this so I ran `git revert 1da4e07ea68c1782f11889f507d3e923d6b9ad85` there. Getting Nix to use that nixpkgs depends on how you're building your system.
