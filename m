From: "bobrik" <bobrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libosmpbf: 1.3.3 -> 1.5.0
Date: Wed, 03 Mar 2021 03:53:51 +0000
Message-ID: <110067.c789408058@nixpkgs.nixlore.dev>
In-Reply-To: <110067@nixpkgs.nixlore.dev>
References: <110067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110067#issuecomment-789408058
X-GitHub-Login: bobrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upgrade broke `x86_64-darwin`: https://hydra.nixos.org/job/nixpkgs/staging-next/libosmpbf.x86_64-darwin

The upstream switched to cmake for builds, but given that the package was introduced as a dependency of `osrm-backend`, which no longer depends on `libosmpbf`, it may be easier to remove than to fix.
