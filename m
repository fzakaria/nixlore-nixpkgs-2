From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tmuxPlugins.dracula: init at unstable-2020-12-2
Date: Mon, 23 Nov 2020 17:59:10 +0000
Message-ID: <104652.c732327603@nixpkgs.nixlore.dev>
In-Reply-To: <104652@nixpkgs.nixlore.dev>
References: <104652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104652#issuecomment-732327603
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm actually not sure then, it just looked like a lot of packages were building when I ran my tests locally. I guess it all checks out. @SuperSandro2000 

They probably where build because you didn't have them locally and they where not available from cache. What counts is what needs to be built before and after the PR.
