From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] documentation: add documentation for buildMaven
Date: Sat, 17 Oct 2020 08:21:32 +0000
Message-ID: <100660.r510968163@nixpkgs.nixlore.dev>
In-Reply-To: <100660@nixpkgs.nixlore.dev>
References: <100660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100660#pullrequestreview-510968163
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

It's getting better. But:

- Again, I tend to think we should not document the "double invocation" method.. But even if we do, it should be mentioned after mvn2nix-maven-plugin.
- Again, it would be easier IMO to understand it all, if the 1st expression the reader will see, is an expression of a derivation that uses `buildMaven`, in the `let repository = `.
