From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsForQt5.kpmcore: 22.08.0 -> 22.12.0
Date: Thu, 15 Sep 2022 08:46:22 +0000
Message-ID: <190893.c1247785064@nixpkgs.nixlore.dev>
In-Reply-To: <190893@nixpkgs.nixlore.dev>
References: <190893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190893#issuecomment-1247785064
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you running it via `nix-shell`? It needs to be installed via `environment.systemPackages` for the policy kit files to be used.
