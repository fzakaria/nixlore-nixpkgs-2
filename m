From: "Necoro" <Necoro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] podman: add darwin wrapper and wrap gvproxy
Date: Tue, 16 Sep 2025 01:12:56 +0000
Message-ID: <161130.c3294494709@nixpkgs.nixlore.dev>
In-Reply-To: <161130@nixpkgs.nixlore.dev>
References: <161130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161130#issuecomment-3294494709
X-GitHub-Login: Necoro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zowoq Sorry to resurrect such an old (and closed) PR: Do you recall whether it was deliberate to include `pkgs.gvproxy` unconditionally? The original patch (#157134) put it behind a `lib.optionals stdenv.isDarwin`
