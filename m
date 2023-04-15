From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kanidm: BindMount certificate paths
Date: Sat, 15 Apr 2023 21:27:58 +0000
Message-ID: <206719.c1509978399@nixpkgs.nixlore.dev>
In-Reply-To: <206719@nixpkgs.nixlore.dev>
References: <206719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206719#issuecomment-1509978399
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I still don’t know why the test passes on my PC but fails on ofborg.
The added commit merges bind paths, so they don’t contain any duplicates or nested paths.
As a consequence, the test should run as before (as the cert paths for the test are inside /nix/store, which is already part of BindReadOnlyPaths).
