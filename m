From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "nixos/systemd: Handle template overrides"
Date: Fri, 19 Mar 2021 11:31:54 +0000
Message-ID: <116823.c802767527@nixpkgs.nixlore.dev>
In-Reply-To: <116823@nixpkgs.nixlore.dev>
References: <116823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116823#issuecomment-802767527
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I merged this in - we can bring it back once we figured out how we don't break the container module. Too bad actually testing channels is somewhere buried deep in hydra, and not easily exposed as an attribute.
