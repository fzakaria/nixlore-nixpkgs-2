From: "chasevasic" <chasevasic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Systemd services should allow wildcards in some attributes like `requiredBy`
Date: Sun, 17 Sep 2023 10:11:47 +0000
Message-ID: <254946.c1722443079@nixpkgs.nixlore.dev>
In-Reply-To: <254946@nixpkgs.nixlore.dev>
References: <254946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/254946#issuecomment-1722443079
X-GitHub-Login: chasevasic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for RequiredBy, at least, i get this when I try to use a wildcard:
Failed to enable unit: "acme-*.service" is not a valid unit name.
