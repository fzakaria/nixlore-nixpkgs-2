From: "Xyz00777" <Xyz00777@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_NixOS_23.11_=E2=80=94_Feature_Freeze_&_Release_Blockers?=
Date: Fri, 01 Dec 2023 00:20:22 +0000
Message-ID: <259040.c1835049832@nixpkgs.nixlore.dev>
In-Reply-To: <259040@nixpkgs.nixlore.dev>
References: <259040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259040#issuecomment-1835049832
X-GitHub-Login: Xyz00777
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > #244742 is a blocker and the workarounds from Ubuntu/Debian will not work for us since we can't predict rebuilds of mesa.
> 
> I want to highlight this. After updating today I just ran into this problem with slack (though there [an update](https://github.com/NixOS/nixpkgs/pull/270440) seems to resolve it) and Elements (this exact issue: #261997). This is pretty terrible because it breaks the main application people are using to chat in the Nix community for maybe almost everyone.

it also had broken my Bitwarden and Obsidian, fixed with removing the old GPU Shaders but still it was really confusing...
