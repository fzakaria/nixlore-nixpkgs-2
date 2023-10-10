From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prefetch-npm-deps: read url bodies within the retry loop
Date: Tue, 10 Oct 2023 12:27:13 +0000
Message-ID: <260011.r1667491093@nixpkgs.nixlore.dev>
In-Reply-To: <260011@nixpkgs.nixlore.dev>
References: <260011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260011#pullrequestreview-1667491093
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Ran `nix-build -A bitwarden.npmDeps --check` 20 times on 48 cores with no failures! Thanks!

Reviewed-by: amarshall <amarshall@users.noreply.github.com>
