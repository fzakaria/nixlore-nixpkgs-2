From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.callCabal2nix: allow setting source filter
Date: Tue, 11 Oct 2022 16:30:37 +0000
Message-ID: <195285.c1274967630@nixpkgs.nixlore.dev>
In-Reply-To: <195285@nixpkgs.nixlore.dev>
References: <195285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195285#issuecomment-1274967630
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Incidentally though, I see that I should be using self in the reference there in the code, since otherwise it won't be possible to override properly. Will fix this soon.
