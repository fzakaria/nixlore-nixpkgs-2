From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell.compiler.*: assert that host->target == build->target tools
Date: Tue, 30 Nov 2021 02:34:38 +0000
Message-ID: <147966.c982223827@nixpkgs.nixlore.dev>
In-Reply-To: <147966@nixpkgs.nixlore.dev>
References: <147966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147966#issuecomment-982223827
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sternenseemann Err now we are getting into the issue that GHC's outer build system requires build == host. Those commands are run at build time too, and don't just end up in the config file.
