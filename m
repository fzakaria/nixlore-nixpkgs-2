From: "ppenguin" <ppenguin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `users.users.<name>.autoSubUidGidRange = true` creates overlapping Ids for normal and system users
Date: Sat, 07 Oct 2023 15:24:39 +0000
Message-ID: <259588.c1751738164@nixpkgs.nixlore.dev>
In-Reply-To: <259588@nixpkgs.nixlore.dev>
References: <259588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259588#issuecomment-1751738164
X-GitHub-Login: ppenguin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed that here (https://github.com/NixOS/nixpkgs/blob/81e8f48ebdecf07aab321182011b067aafc78896/nixos/modules/config/users-groups.nix#L355C27-L355C27) the default for normal users is to generate sub*ids if none are specified and not explicitly disabled, which is ok (most system users wouldn't need to run podman), but I coundn't find where the actual generation script resides...
