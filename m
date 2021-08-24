From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/48] haskellPackages: update stackage and hackage
Date: Tue, 24 Aug 2021 04:22:22 +0000
Message-ID: <135453.c904311913@nixpkgs.nixlore.dev>
In-Reply-To: <135453@nixpkgs.nixlore.dev>
References: <135453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135453#issuecomment-904311913
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`hercules-ci-agent` and `hinit` both seem to be failing because `tomland` failed to compile on darwin:
https://hydra.nixos.org/build/150515279

log: https://hydra.nixos.org/build/150515279/nixlog/1

This is strange since the build does appear to finish.  I wonder what ended up going wrong?  I wouldn't be surprised if this stopped failing if we just restarted the build, but it would be great if we didn't have to frequently restart darwin builds.
