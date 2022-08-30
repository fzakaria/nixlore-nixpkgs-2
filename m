From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yabai: 3.3.10 -> 4.0.4
Date: Tue, 30 Aug 2022 18:37:51 +0000
Message-ID: <188322.c1232025473@nixpkgs.nixlore.dev>
In-Reply-To: <188322@nixpkgs.nixlore.dev>
References: <188322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188322#issuecomment-1232025473
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Excuse my Nix inexperience, but would it be possible to use the binary release only for aarch64-darwin systems? Either way, my changes in #188781 are redundant (and my bad for missing this pull request).

That would be a fine compromise, although I don't own an aarch64-darwin system to test that on so I'm not sure of how much help I can be.

I think it'd be better to try to get yabai to compile on aarch64-darwin, but im not sure how trivial it'd be. I think we should at least try to get it working before switching to a binary release. Would you mind testing this PR on there?
