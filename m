From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lxd: enable support for experimental LXD UI
Date: Mon, 03 Jul 2023 21:33:39 +0000
Message-ID: <241314.r1511792572@nixpkgs.nixlore.dev>
In-Reply-To: <241314@nixpkgs.nixlore.dev>
References: <241314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241314#pullrequestreview-1511792572
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I would prefer to see this decoupled from the main lxd package. There is no cross dependency and being a separate repo can be deployed separately.

See this commit diff for my proposed changes:

https://github.com/adamcstephens/nixpkgs/commit/720b983299f9aa6ac37dc7283f3bd74463e11bd8
