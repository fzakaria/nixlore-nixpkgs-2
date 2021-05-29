From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/matrix-synapse: preload jemalloc
Date: Sat, 29 May 2021 01:18:34 +0000
Message-ID: <124566.c850743896@nixpkgs.nixlore.dev>
In-Reply-To: <124566@nixpkgs.nixlore.dev>
References: <124566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124566#issuecomment-850743896
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added `withJemalloc` option, defaulting to `true`, as it seems to be the default of the upstream container.
