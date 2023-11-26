From: "JRR3" <JRR3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Flax: missing runtime dependency
Date: Sun, 26 Nov 2023 02:06:09 +0000
Message-ID: <209366.c1826467647@nixpkgs.nixlore.dev>
In-Reply-To: <209366@nixpkgs.nixlore.dev>
References: <209366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/209366#issuecomment-1826467647
X-GitHub-Login: JRR3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am trying to build scvelo, which needs scvi_tools, which in turn needs flax, which uses orbax. The build fails when flax tries to load orbax. Could someone please provide a solution?
