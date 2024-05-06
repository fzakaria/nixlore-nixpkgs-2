From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] top-level: add goPlatform for Go packages
Date: Mon, 06 May 2024 07:27:54 +0000
Message-ID: <256761.c2095352978@nixpkgs.nixlore.dev>
In-Reply-To: <256761@nixpkgs.nixlore.dev>
References: <256761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256761#issuecomment-2095352978
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Marking this as a draft for now until I have time work on this again (hopefully in a few days/weeks). I think I have a better understanding of the design decisions behind Nixpkgs now.

In particular,
- Go provide setup hooks (and standalone fetchGoModules) to allow composing Go with other languages/tools (e.g. similar to Node.js infrastructure).
- buildGo{Module,Package} should be a convenience wrapper for common Go packaging patterns.
