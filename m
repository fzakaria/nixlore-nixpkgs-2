From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/iso-image: fix isoImage.grubTheme = null; logic
Date: Tue, 26 Nov 2024 12:56:23 +0000
Message-ID: <156754.c2500734999@nixpkgs.nixlore.dev>
In-Reply-To: <156754@nixpkgs.nixlore.dev>
References: <156754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156754#issuecomment-2500734999
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Artturin Why are we merging year old stale PRs without testing them? I'm going to revert this for now, after I double check that @phaer is right that reverting this fixes it.
