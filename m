From: "elliottslaughter" <elliottslaughter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] terra: 1.0.4 -> 1.0.5
Date: Wed, 17 Aug 2022 17:46:18 +0000
Message-ID: <187065.c1218319821@nixpkgs.nixlore.dev>
In-Reply-To: <187065@nixpkgs.nixlore.dev>
References: <187065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187065#issuecomment-1218319821
X-GitHub-Login: elliottslaughter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bizarre, Darwin really is failing. I guess this is something specific to Nix because I haven't seen any failures locally.

Anyway, I'm rolling back the broken marker so that we can make progress on this PR. Should pass for Linux on both architectures.
