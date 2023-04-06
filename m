From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cudaPackages: use the same libstdc++ as the rest of nixpkgs
Date: Thu, 06 Apr 2023 00:30:58 +0000
Message-ID: <223664.c1498333331@nixpkgs.nixlore.dev>
In-Reply-To: <223664@nixpkgs.nixlore.dev>
References: <223664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223664#issuecomment-1498333331
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@samuela I cherry-picked the `$out/host-linux-x64/libstdc++.so*` hotfix from https://github.com/NixOS/nixpkgs/pull/222273 since that's probably blocked for another day or two

This one, however, seems to be ready to go. And I already have ideas for a `cudaStdenv` follow-up, thanks to the replies in https://gitlab.kitware.com/cmake/cmake/-/issues/24663#note_1347468 (we're going to make redist easy to use and say goodbye to the `symlinkJoin`, here's a sneak peek: https://github.com/SomeoneSerge/nix-findcudatoolkit-cmake/actions/runs/4624031233/jobs/8178446873)
