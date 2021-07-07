From: "jpotier" <jpotier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] golden-cheetah: 3.5 -> 3.6-DEV2107
Date: Wed, 07 Jul 2021 19:11:49 +0000
Message-ID: <121373.c875861598@nixpkgs.nixlore.dev>
In-Reply-To: <121373@nixpkgs.nixlore.dev>
References: <121373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121373#issuecomment-875861598
X-GitHub-Login: jpotier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a crash with 3.5 (as currently packaged in NixOS). It's probably tied to the way we build it (according to upstream):
- https://github.com/GoldenCheetah/GoldenCheetah/issues/3909

As it is now, golden-cheetah is unusable.
