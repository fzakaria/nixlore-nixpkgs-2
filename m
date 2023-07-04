From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coding-conventions: include the preceding upstream version
Date: Tue, 04 Jul 2023 19:02:51 +0000
Message-ID: <234201.c1620629174@nixpkgs.nixlore.dev>
In-Reply-To: <234201@nixpkgs.nixlore.dev>
References: <234201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234201#issuecomment-1620629174
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should we update `unstableGitUpdater` to handle and preserve version numbers done like the new convention? Right now it will revert them to not include the latest upstream tag (if one exists)
