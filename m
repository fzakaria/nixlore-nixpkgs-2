From: "AmandaCameron" <AmandaCameron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoModule: forward prePatch, postPatch and postBuild to vendoring
Date: Fri, 03 Feb 2023 13:10:57 +0000
Message-ID: <212800.c1415851770@nixpkgs.nixlore.dev>
In-Reply-To: <212800@nixpkgs.nixlore.dev>
References: <212800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212800#issuecomment-1415851770
X-GitHub-Login: AmandaCameron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This also breaks the woodpecker-ci packages, as common has [this postBuild](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/tools/continuous-integration/woodpecker/common.nix#L17-L23)
  
Rather, it will break them, once the 0.15 branch is done with, because they stoped manually vendoring their deps.
