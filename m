From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: neovim: customRC causes regular config files not to be imported
Date: Tue, 04 Aug 2020 21:02:11 +0000
Message-ID: <93825.c668823615@nixpkgs.nixlore.dev>
In-Reply-To: <93825@nixpkgs.nixlore.dev>
References: <93825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93825#issuecomment-668823615
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In general, Nixpkgs lacks _automatic_ documentation to configuration options of derivations. Not automatically generated configuration docs are available [here](https://nixos.org/nixpkgs/manual/#chap-packages). You are experiencing a symptom of this big issue. I'd recommend users in general to read the source code before `.override`ing a drv. Feel free to PR a documentation section to https://nixos.org/nixpkgs/manual/#chap-packages - i.e in https://github.com/NixOS/nixpkgs/tree/67ae7987e99035e8488f03eb3180851616d97c18/doc/builders/packages/
