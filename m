From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dotnetCorePackages.sdk_5_0: 5.0.200 -> 5.0.202 and fix build failure of `osu-lazer` and `ryujinx`
Date: Thu, 15 Apr 2021 16:32:03 +0000
Message-ID: <119456.c820566395@nixpkgs.nixlore.dev>
In-Reply-To: <119456@nixpkgs.nixlore.dev>
References: <119456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119456#issuecomment-820566395
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I reverted changes of update script now, but they would not able to work until maintainers update their global `nixpkgs` to have this PR included (normally, until this PR gets into nixos-unstable).

You should create your PRs from a recent master version anyway and not from nixos-unstable. Otherwise it is more likely to have merge conflicts and incompatibilities with other changes.
