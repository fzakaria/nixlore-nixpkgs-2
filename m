From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] r-modules: R bioc updater revised
Date: Mon, 06 Sep 2021 22:41:50 +0000
Message-ID: <127790.c913876338@nixpkgs.nixlore.dev>
In-Reply-To: <127790@nixpkgs.nixlore.dev>
References: <127790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127790#issuecomment-913876338
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can:
  nix-instantiate generate-shell.nix | xargs nix-store -q --tree
There's also --graph that produces Graphviz dot files.

Firefox get's pulled in via openjdk, required by the base R package.  I
agree this is excessive and we should take a look at it, but maybe not
in this PR.
