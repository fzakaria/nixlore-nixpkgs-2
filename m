From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Kernels for 2022-08-17
Date: Fri, 19 Aug 2022 08:06:24 +0000
Message-ID: <187138.c1220376992@nixpkgs.nixlore.dev>
In-Reply-To: <187138@nixpkgs.nixlore.dev>
References: <187138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187138#issuecomment-1220376992
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did 5.4 hardened build for you?  It apparently hasn't succeeded on Hydra, since April already: https://hydra.nixos.org/job/nixpkgs/trunk/linux_5_4_hardened.x86_64-linux/all

I'm rather thinking of marking it as broken or completely removing (any hardened < 5.10, probably).
