From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Hydra failure] attribute 'elkPackages' missing, at /build/source/pkgs/tools/misc/logstash/6.x.nix:58:30
Date: Fri, 18 Jun 2021 06:24:14 +0000
Message-ID: <127274.c863789751@nixpkgs.nixlore.dev>
In-Reply-To: <127274@nixpkgs.nixlore.dev>
References: <127274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127274#issuecomment-863789751
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This job has been robust against this inconsistency in `tests` until a change in the last 2 days.
I hope we can repair this recent change, because that will save complexity in the packages. I'll attempt to git bisect.
