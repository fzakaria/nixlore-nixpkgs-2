From: "tetov" <tetov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/geoclue2: add extraConfig option
Date: Wed, 01 Jul 2026 06:59:18 +0000
Message-ID: <254060.c4851210479@nixpkgs.nixlore.dev>
In-Reply-To: <254060@nixpkgs.nixlore.dev>
References: <254060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254060#issuecomment-4851210479
X-GitHub-Login: tetov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I will test this out later today to review, but I was wondering if it would be possible to use a freeform module here, where already defined options could be set alongside any custom options as long as they have an ini compatible value. services.grafana does this (and there are simpler examples but that's what came to mind) https://github.com/NixOS/nixpkgs/blob/nixos-26.05/nixos/modules/services/monitoring/grafana.nix .
