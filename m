From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poetry: apply toPythonApplication
Date: Wed, 30 Mar 2022 11:55:45 +0000
Message-ID: <165906.c1083047332@nixpkgs.nixlore.dev>
In-Reply-To: <165906@nixpkgs.nixlore.dev>
References: <165906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165906#issuecomment-1083047332
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR breaks downstream `poetry2nix` usage involving some of the `mkdocs-*` plugin packages.

Can we revert this change? It doesn't seem necessary.
