From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] {caddy2,h2o}: use hash of path as ETag in Nix store (take 2)
Date: Thu, 27 Feb 2025 05:33:27 +0000
Message-ID: <222354.c2686956486@nixpkgs.nixlore.dev>
In-Reply-To: <222354@nixpkgs.nixlore.dev>
References: <222354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222354#issuecomment-2686956486
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sephil I did not see it in their code base. I am not entirely sure if they would even accept the patch or not since it is quite setup-specific. Do you think we could maintain it in Nix to use the work you have done? Last week I went to Thaiger Sprint 2025 & hacked out what I think is a decent H2O module that could be ready for general usage. This patch would be icing on the cake for Nix users with a free caching win that does not require maintenance of the H2O user.
