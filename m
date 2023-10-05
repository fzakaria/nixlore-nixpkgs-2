From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nushellPlugins: fixes
Date: Thu, 05 Oct 2023 19:30:40 +0000
Message-ID: <258961.c1749522073@nixpkgs.nixlore.dev>
In-Reply-To: <258961@nixpkgs.nixlore.dev>
References: <258961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258961#issuecomment-1749522073
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That was easier than I expected.  Just passing `--version=skip` to `nix-update-script` makes it check the hash regardless of the value of `version`.
