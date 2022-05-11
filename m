From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: add git-jump to PATH
Date: Wed, 11 May 2022 21:05:22 +0000
Message-ID: <172091.c1124294518@nixpkgs.nixlore.dev>
In-Reply-To: <172091@nixpkgs.nixlore.dev>
References: <172091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172091#issuecomment-1124294518
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We also install quite a few contrib things under ``$out/share/git/contrib/`` already and not having them in the PATH is inconvenient. I don't think this PR should be blocked by this and the contrib directory is only 1.1MB in size.
