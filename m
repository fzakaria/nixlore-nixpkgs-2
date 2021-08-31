From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Error: ipfs repo needs migration
Date: Tue, 31 Aug 2021 04:02:47 +0000
Message-ID: <113343.c908879189@nixpkgs.nixlore.dev>
In-Reply-To: <113343@nixpkgs.nixlore.dev>
References: <113343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113343#issuecomment-908879189
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I went with the easy solution, just running the migrator on preStart.
https://github.com/NixOS/nixpkgs/pull/136261
The repo migration itself said that those were safe https://github.com/ipfs/fs-repo-migrations/blob/master/run.md
Happy to take feedback.
