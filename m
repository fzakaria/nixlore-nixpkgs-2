From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pkgs/tools: switch to fetchFromGitHub part 2
Date: Sun, 19 Sep 2021 21:04:28 +0000
Message-ID: <138573.c922536842@nixpkgs.nixlore.dev>
In-Reply-To: <138573@nixpkgs.nixlore.dev>
References: <138573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138573#issuecomment-922536842
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you please replace hash with sha256? Thanks, some scripts fail to updated when no specific hash is declared for example nix-update and nixpkgs-update.
