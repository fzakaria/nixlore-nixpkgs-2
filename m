From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mattermost: huge rewrite/refactor
Date: Sun, 30 Oct 2022 22:23:05 +0000
Message-ID: <198040.c1296364528@nixpkgs.nixlore.dev>
In-Reply-To: <198040@nixpkgs.nixlore.dev>
References: <198040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198040#issuecomment-1296364528
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These are our current options:
- Run mattermost inside FHSUserEnv so we can install and use plugins directly from the marketplace
- Patch Go code so we can populate our patchelfed plugins managed via Nix and it will be able to read them from the Nix store
- Drop the current poorly implemented plugins "support" until we figure out the previous two options

I am personally in favor of the last option for now.
