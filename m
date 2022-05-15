From: "danderson" <danderson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clang python bindings
Date: Sun, 15 May 2022 23:05:46 +0000
Message-ID: <89214.c1127079305@nixpkgs.nixlore.dev>
In-Reply-To: <89214@nixpkgs.nixlore.dev>
References: <89214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89214#issuecomment-1127079305
X-GitHub-Login: danderson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying to upgrade the CadQuery derivation, but due to a tree of dependency changes, I now also need clang's python bindings to exist.

@Grawp the commit you referenced for "how to make the pip installation work" no longer exists. Do you still have WIP code to demonstrate how you got `pip` to work correctly? IIUC, it's the only blocker to getting @bjornfor's changes into a formal PR, so that I can start walking back up the dependency tree and upgrade the derivation I care about :)
