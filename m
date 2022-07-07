From: "MagicRB" <MagicRB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add pkgs.callOverlay function
Date: Thu, 07 Jul 2022 19:24:33 +0000
Message-ID: <180557.c1178118122@nixpkgs.nixlore.dev>
In-Reply-To: <180557@nixpkgs.nixlore.dev>
References: <180557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180557#issuecomment-1178118122
X-GitHub-Login: MagicRB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will fail with `final.callPackage` ive done this in my dotfiles and you need to create a new `callPackage` with `callPackageWith` also id like to see a function on lists like `callOverlay`
