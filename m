From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] r-documentation: discuss hydra builds
Date: Tue, 12 Oct 2021 04:10:49 +0000
Message-ID: <141229.c940639720@nixpkgs.nixlore.dev>
In-Reply-To: <141229@nixpkgs.nixlore.dev>
References: <141229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141229#issuecomment-940639720
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we should try to fix builds as they break, fortunately most of the time the fix is usually pretty simple. When it's not an easy fix we can at least mark it as broken so hydra doesn't waste time on it. If there's a user who needs it we should aim to fix it with a higher priority, but this shouldn't necessarially make it a core package.

I haven't checked yet but we could take a look at the dependency graph and see which packages are hubs, these would be good candidates for core packages.
