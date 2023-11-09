From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update/fix several python packages
Date: Thu, 09 Nov 2023 09:28:46 +0000
Message-ID: <250349.c1803465538@nixpkgs.nixlore.dev>
In-Reply-To: <250349@nixpkgs.nixlore.dev>
References: <250349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250349#issuecomment-1803465538
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @GaetanLepage python3Packages.dalle-mini is still broken on master, can you elaborate why this PR not relevant anymore ?

Yes, the problem is that this PR was a mess (it included at first a lot of packages).

I made a separate PR to address `dalle-mini`: #266430
I am also investigating the problem with `distrax`.
