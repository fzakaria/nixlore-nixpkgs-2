From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmopolitan: init at 0.3
Date: Sun, 28 Feb 2021 11:06:07 +0000
Message-ID: <114628.c787434473@nixpkgs.nixlore.dev>
In-Reply-To: <114628@nixpkgs.nixlore.dev>
References: <114628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114628#issuecomment-787434473
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We rely on the bundled compiler that's in the github repos. We probably shouldn't, I'll work on that.

Done in [this branch](https://github.com/lourkeur/nixpkgs/tree/cosmopolitan%2Bgcc_inject). Needs to be gcc9 because there's a few spots that won't compile with gcc10.

[Upstream](https://github.com/jart/cosmopolitan/blob/e641584a56bdc62240f565dab7afa284ce1ff33b/Makefile#L11) says that
>A modern C compiler that's statically-linked comes included as a courtesy.

so we shouldn't lose any magic by doing this.
