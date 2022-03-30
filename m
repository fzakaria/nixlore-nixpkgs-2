From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] DO NOT MERGE.
Date: Wed, 30 Mar 2022 22:24:35 +0000
Message-ID: <166484.c1083693436@nixpkgs.nixlore.dev>
In-Reply-To: <166484@nixpkgs.nixlore.dev>
References: <166484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166484#issuecomment-1083693436
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ah crap, I only wanted ofborg to build on x86_64.

Actually it's good that the arm64 build is running.  That one has to rebuild `pcre`, which is the source of the problem.  The `x86_64` build is using a cached build output from hydra, an I suspect the source of the corruption is actually that cached output.

We'll see.  Please don't nuke the arm64 build.
