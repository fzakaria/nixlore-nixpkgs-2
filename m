From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add MicroBlaze architecture
Date: Wed, 06 Jul 2022 19:27:14 +0000
Message-ID: <178310.c1176595359@nixpkgs.nixlore.dev>
In-Reply-To: <178310@nixpkgs.nixlore.dev>
References: <178310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178310#issuecomment-1176595359
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sternenseemann: I'm pretty new to the microblaze architecture, I don't even know if I'll compile a microblaze kernel using Nix anytime soon.

I also don't think Linux provides a generic defconfig for microblaze (in 5.15.50 there is only `mmu_defconfig`), and since it's an architecture specific for embedded, I think people will want to provide their own config.
