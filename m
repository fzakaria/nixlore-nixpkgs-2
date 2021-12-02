From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.rdkit: fix on aarch64-darwin
Date: Thu, 02 Dec 2021 08:08:24 +0000
Message-ID: <148238.c984383749@nixpkgs.nixlore.dev>
In-Reply-To: <148238@nixpkgs.nixlore.dev>
References: <148238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148238#issuecomment-984383749
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Result of `nixpkgs-review pr 148238` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

mhm. maybe this is nixpkgs-review's fault because it relies on ofborg's output to figure out what packages needs to be build. And ofborg does not seem to have aarch64-darwin packages here (https://gist.github.com/GrahamcOfBorg/b72aef73e2c6b7fef23857f53a197829)
