From: "ymatsiuk" <ymatsiuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fluxus: switch to racket_7_9
Date: Sat, 20 Nov 2021 16:25:57 +0000
Message-ID: <146683.c974674643@nixpkgs.nixlore.dev>
In-Reply-To: <146683@nixpkgs.nixlore.dev>
References: <146683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146683#issuecomment-974674643
X-GitHub-Login: ymatsiuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have you considered `racket.overridAttrs(...)` inside the fluxus derivation? It makes more sense than introducing a separate version for a single package 😉
