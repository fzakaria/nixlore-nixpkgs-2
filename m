From: "farnoy" <farnoy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [nixos-container] Make nixos containers use unified cgroupsv2
Date: Sat, 29 Oct 2022 21:23:10 +0000
Message-ID: <198526.c1295980306@nixpkgs.nixlore.dev>
In-Reply-To: <198526@nixpkgs.nixlore.dev>
References: <198526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198526#issuecomment-1295980306
X-GitHub-Login: farnoy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure how to get automated checks to run my integration test. I defined my new test in `all-tests.nix`, but it only runs those in `pkgs/tools/virtualization/nixos-container/default.nix`. I don't know what "passthru" tests are either.

Let me know what should be done in this case. I still have to redo the commit history before it's mergeable, I wanted one of the builds to fail on my regression test but it was never ran.
