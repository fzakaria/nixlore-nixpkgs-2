From: "chreekat" <chreekat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixosTest: adds support for lib.extend
Date: Tue, 13 Jun 2023 17:44:35 +0000
Message-ID: <235874.c1589763553@nixpkgs.nixlore.dev>
In-Reply-To: <235874@nixpkgs.nixlore.dev>
References: <235874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235874#issuecomment-1589763553
X-GitHub-Login: chreekat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The code is very different from the description of the PR! You're not just bringing in lib.extend, you're bringing in all of lib. Right? Or am I reading it wrong.

I don't know whether or not inheriting lib has consequences, but I think the commit should describe what it's doing a lot more explicitly.

Plus, I don't understand the rest of the comment either. Is the example code something you couldn't do before, that works now? But the line above it is describing the way things were, rather than the way they are now? It's a bit confusing!
