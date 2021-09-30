From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gocryptfs: mounting as non-root broken
Date: Thu, 30 Sep 2021 01:39:23 +0000
Message-ID: <139939.c930679608@nixpkgs.nixlore.dev>
In-Reply-To: <139939@nixpkgs.nixlore.dev>
References: <139939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139939#issuecomment-930679608
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The solution is to postfix fuse instead of prefix
