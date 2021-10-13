From: "VergeDX" <VergeDX@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fishPlugins.replay: init at 1.2.0
Date: Wed, 13 Oct 2021 10:26:58 +0000
Message-ID: <141065.c942155901@nixpkgs.nixlore.dev>
In-Reply-To: <141065@nixpkgs.nixlore.dev>
References: <141065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141065#issuecomment-942155901
X-GitHub-Login: VergeDX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made the changes, but it fails in the `checkPhase` because the `replay` command was not found.
It seems the `fishtape` will not load the plugins before testing...? I'm confused...
