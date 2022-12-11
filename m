From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Coredns add plugins
Date: Sun, 11 Dec 2022 17:49:40 +0000
Message-ID: <205649.c1345615724@nixpkgs.nixlore.dev>
In-Reply-To: <205649@nixpkgs.nixlore.dev>
References: <205649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205649#issuecomment-1345615724
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't quite understand. Do you want to see plugins being able to be pinned? If so, then yeah, that would be good. I'll think of ways how to do that.

It's all in how you specify the package to `go get` (so just what you pass to `externalPlugins` would be affected), see https://go.dev/ref/mod#modules-overview.

> I'm afraid I'm not confident enough in my Go package management to understand how that would be done. That would be really great to have, though!

I can work on an example when I get a chance.

I'm going to mark this as a draft since there's still some uncertainty here (if you disagree, let me know).
