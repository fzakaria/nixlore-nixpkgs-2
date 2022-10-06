From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nixpkgs: make `nixpkgs.config` mergeable
Date: Thu, 06 Oct 2022 20:31:53 +0000
Message-ID: <194207.c1270643907@nixpkgs.nixlore.dev>
In-Reply-To: <194207@nixpkgs.nixlore.dev>
References: <194207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194207#issuecomment-1270643907
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth AFAIU `pkgs/top-level/config.nix` doesn't have a definition for `packageOverrides`, so there's (1) no logic duplicated and (2) the merging issue doesn't even exist here. Or am I misunderstanding you? :)
