From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] woodpecker-cli: patch out spurious CA certs errors
Date: Wed, 03 Aug 2022 22:20:20 +0000
Message-ID: <184968.r1061072544@nixpkgs.nixlore.dev>
In-Reply-To: <184968@nixpkgs.nixlore.dev>
References: <184968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184968#pullrequestreview-1061072544
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The patch only touches a function used in the CLI, can you adjust this to only add the patch to the CLI? It'll prevent useless rebuilds. Looks good otherwise, thank you!
