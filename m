From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: 246 -> 246.4
Date: Sat, 12 Sep 2020 06:13:45 +0000
Message-ID: <97658.c691422414@nixpkgs.nixlore.dev>
In-Reply-To: <97658@nixpkgs.nixlore.dev>
References: <97658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97658#issuecomment-691422414
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat what do you think of creating a `systemd` branch and jobset that builds `nixos/release-small.nix`? We could also have such branch and jobset for gcc/binutils and future PR's could reuse those jobsets. At least that way the core is being build.
