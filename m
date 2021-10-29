From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.qcs-api-client: 0.8.0 -> 0.14.0
Date: Fri, 29 Oct 2021 20:37:07 +0000
Message-ID: <143410.c955033651@nixpkgs.nixlore.dev>
In-Reply-To: <143410@nixpkgs.nixlore.dev>
References: <143410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143410#issuecomment-955033651
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This upgrade broke ``python3Packages.pyquil``, which (due to bug fixed in https://github.com/rigetti/pyquil/pull/1404) expected qcs-api-client <= 0.9.0. Please do a full nix-review next time, this PR shouldn't have been accepted without fixing the downstream build failure. I'm making a PR that will fix this right now.
