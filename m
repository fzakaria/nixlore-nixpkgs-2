From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-info: fix error when no channel installed
Date: Mon, 30 Jan 2023 13:38:35 +0000
Message-ID: <210864.r1275176401@nixpkgs.nixlore.dev>
In-Reply-To: <210864@nixpkgs.nixlore.dev>
References: <210864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210864#pullrequestreview-1275176401
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Overall I think the implementation can still not cover the edge cases. Can't we just handle the errors gracefully and simply print unknown for flake only systems.
