From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildDotnetModule: init
Date: Fri, 24 Sep 2021 13:57:20 +0000
Message-ID: <139222.c926646533@nixpkgs.nixlore.dev>
In-Reply-To: <139222@nixpkgs.nixlore.dev>
References: <139222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139222#issuecomment-926646533
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the issue of duplicated large generated files, using upstream lock file is indeed the easiest way. But to remind, we can also use collect them and generate dependencies in a single run to a single file like what we did with `nodePackages`, which shares common dependencies.
But of course, this PR is the first step to abstract this building process.
