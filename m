From: "dnadlinger" <dnadlinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: arpack fails to build under aarch64 Darwin
Date: Thu, 23 Dec 2021 13:48:26 +0000
Message-ID: <140041.c1000317116@nixpkgs.nixlore.dev>
In-Reply-To: <140041@nixpkgs.nixlore.dev>
References: <140041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140041#issuecomment-1000317116
X-GitHub-Login: dnadlinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/NixOS/nixpkgs/issues/127608 – but we should really fix this in gfortran, rather than requiring every derivation to copy/paste the `hardeningDisable` line.
