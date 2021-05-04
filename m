From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snapdragon-profiler: init at v2021.2
Date: Tue, 04 May 2021 23:21:12 +0000
Message-ID: <121742.c832310180@nixpkgs.nixlore.dev>
In-Reply-To: <121742@nixpkgs.nixlore.dev>
References: <121742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121742#issuecomment-832310180
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Result of `nixpkgs-review pr 121742` at [effcef6](https://github.com/NixOS/nixpkgs/commit/effcef61d30f8e9a5eee23b54126950cc4a8f24d) run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)
> 
> 1 package failed to build:
> Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
> Please exercise your independent judgement.

This is to be expected, as it cannot meet the `requireFile` requirement without manually adding it to the store. Logs do seem to confirm this.
