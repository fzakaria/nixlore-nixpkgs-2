From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add MicroBlaze architecture
Date: Wed, 06 Jul 2022 18:47:11 +0000
Message-ID: <178310.c1176557942@nixpkgs.nixlore.dev>
In-Reply-To: <178310@nixpkgs.nixlore.dev>
References: <178310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178310#issuecomment-1176557942
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`stdenv.hostPlatform.linux-kernel` doesn't get populated for microblaze{,el}-linux, so you can't build the linux kernel, is that intentional?
