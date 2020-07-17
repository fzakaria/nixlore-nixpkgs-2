From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] commitIdFromGitRepo: fix stackoverflow if many branches are used.
Date: Fri, 17 Jul 2020 17:43:04 +0000
Message-ID: <93337.c660249620@nixpkgs.nixlore.dev>
In-Reply-To: <93337@nixpkgs.nixlore.dev>
References: <93337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93337#issuecomment-660249620
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra Do you have an example of how one would use `fetchGit` or `fetchTree` to get the revision? I'd gladly start using those two over `commitIdFromGitRepo` if there is a way to communicate this information in Nix.
