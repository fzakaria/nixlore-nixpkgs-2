From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minimal-bootstrap: use recursive FOD to make nix unpack bootstrap sources
Date: Tue, 18 Jul 2023 21:45:34 +0000
Message-ID: <241001.c1641035965@nixpkgs.nixlore.dev>
In-Reply-To: <241001@nixpkgs.nixlore.dev>
References: <241001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241001#issuecomment-1641035965
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Isn't `nix-build '<nixpkgs>' -A make-minimal-bootstrap-sources` relying on the previous tarball to build itself?
