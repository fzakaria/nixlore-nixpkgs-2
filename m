From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gocryptfs: mounting as non-root broken
Date: Thu, 30 Sep 2021 07:19:02 +0000
Message-ID: <139939.c930910304@nixpkgs.nixlore.dev>
In-Reply-To: <139939@nixpkgs.nixlore.dev>
References: <139939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139939#issuecomment-930910304
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > The solution is to postfix fuse instead of prefix
> 
> What do you mean by postfix fuse?

I meant use --suffix instead of --prefix here https://github.com/NixOS/nixpkgs/pull/138532/files#diff-993678093cadc7b431e6e7229421191a397df5d6574b0620358fc1bc1e6e98a7R56
