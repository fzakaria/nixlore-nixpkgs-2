From: "calbrecht" <calbrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Node packages include peer dependencies
Date: Mon, 01 Jun 2020 19:35:15 +0000
Message-ID: <89269.r422114413@nixpkgs.nixlore.dev>
In-Reply-To: <89269@nixpkgs.nixlore.dev>
References: <89269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89269#pullrequestreview-422114413
X-GitHub-Login: calbrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if this is really what we want. PeerDependencies are ment to be installed next to module and not inside it's node_modules. See https://classic.yarnpkg.com/en/docs/dependency-types#toc-peerdependencies
