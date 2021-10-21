From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.owncast: fix eval
Date: Thu, 21 Oct 2021 15:56:25 +0000
Message-ID: <142041.c948751554@nixpkgs.nixlore.dev>
In-Reply-To: <142041@nixpkgs.nixlore.dev>
References: <142041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142041#issuecomment-948751554
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

no need to be sorry and hope you're doing well with your medical issue
nixos tests can be tested with `nix-build nixos/release.nix -A tests.owncast.x86_64-linux`
the error could be because of the sandbox or something could be wrong with the test
