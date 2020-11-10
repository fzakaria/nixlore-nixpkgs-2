From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] postgresql: add debug versions
Date: Tue, 10 Nov 2020 21:02:45 +0000
Message-ID: <103287.c724964511@nixpkgs.nixlore.dev>
In-Reply-To: <103287@nixpkgs.nixlore.dev>
References: <103287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103287#issuecomment-724964511
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You put `separateDebugInfo` on the postgresqlWithPackage derivation, not postgresql itself.

To compute the closure size, use `nix path-info -S` as recommented by the PR template instead of du.
