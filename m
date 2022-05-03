From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Update public-inbox to 1.8.0 and add systemd services
Date: Tue, 03 May 2022 06:08:42 +0000
Message-ID: <104457.c1115768447@nixpkgs.nixlore.dev>
In-Reply-To: <104457@nixpkgs.nixlore.dev>
References: <104457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104457#issuecomment-1115768447
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently there isn't a single module within NixOS that uses `confinement`. Merging this PR as-is would set a precedent. I'm not saying that is a good or bad precedent, but I'm saying it is a precedent people should understand and agree to. Given how overzealous this community is about hardening services I see it as almost a certainty that countless modules will start using `confinement` as soon as developers are aware of the change this PR introduces.

So what are all of the implications of using `confinement`? Should you remove `confinement` from this PR, merge, then take this discussion elsewhere and depending on the outcome of that conversation start a new PR to add `confinement` back?
