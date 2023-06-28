From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Add SerenityOS as target
Date: Wed, 28 Jun 2023 08:35:29 +0000
Message-ID: <186484.c1610999244@nixpkgs.nixlore.dev>
In-Reply-To: <186484@nixpkgs.nixlore.dev>
References: <186484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186484#issuecomment-1610999244
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should consider keeping enough patches for Serenity in-tree to make stdenv work but not patches and conditionals outside of that scope. I think there is less work overall if Serenity testers don't have to build their own toolchains and if we don't have to work around their conditionals in the leaf packages here.

Accumulating patches for toolchains isn't such a terrible thing. It would be a resource for people looking to port toolchains elsewhere and if there are problems at least its not something that we deal with on the master branch.
