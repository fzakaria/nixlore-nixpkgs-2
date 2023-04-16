From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.duckdb-engine: 0.6.9 -> 0.7.0
Date: Sun, 16 Apr 2023 11:50:11 +0000
Message-ID: <226252.c1510339694@nixpkgs.nixlore.dev>
In-Reply-To: <226252@nixpkgs.nixlore.dev>
References: <226252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226252#issuecomment-1510339694
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, sqlalchemy 2.0 wasn't officially supported until 0.7.0, so I don't think it makes sense to do anything in `postPatch`. This PR is bumping the version to 0.7.0.
