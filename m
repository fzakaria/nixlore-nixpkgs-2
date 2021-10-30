From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Optimize Nix build CPU utilization with NIX_MAX_CORES
Date: Sat, 30 Oct 2021 12:24:11 +0000
Message-ID: <141266.c955200790@nixpkgs.nixlore.dev>
In-Reply-To: <141266@nixpkgs.nixlore.dev>
References: <141266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141266#issuecomment-955200790
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

if only we could make this configurable like max-cores 🙁 `-jN -l$((2 * N))` seems to be ideal to maximize cpu utilization on parallel builds, but understandably not all people would want that either
