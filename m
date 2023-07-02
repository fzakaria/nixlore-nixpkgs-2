From: "theduke" <theduke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tokio-console: 0.1.7 -> 0.1.8
Date: Sun, 02 Jul 2023 17:54:33 +0000
Message-ID: <241097.c1616750597@nixpkgs.nixlore.dev>
In-Reply-To: <241097@nixpkgs.nixlore.dev>
References: <241097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241097#issuecomment-1616750597
X-GitHub-Login: theduke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note: the Cargo.lock patch is required because otherwise the build fails with "the lockfile must be updated".

I guess because the Cargo.toml and lockfile are not in sync in the tag.
