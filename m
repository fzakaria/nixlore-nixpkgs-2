From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpp-utilities: 5.14.0 -> 5.15.0
Date: Fri, 27 May 2022 08:58:18 +0000
Message-ID: <174877.c1139421756@nixpkgs.nixlore.dev>
In-Reply-To: <174877@nixpkgs.nixlore.dev>
References: <174877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174877#issuecomment-1139421756
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I see that you're often upgrading c++utilities and qtutilities and I'm wondering why you're not upgrading syncthingtray as well, it is already quite outdated: [https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/misc/syncthingtray/default.nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/misc/syncthingtray/default.nix?rgh-link-date=2022-05-27T07%3A58%3A43Z)

@r-ryantm is an automatic version upgrades bot. It failed to update automatically syncthingtray due to the new `qtforkawesome` dependency that made the update build fail and hence no PR was open for it. It's updated since https://github.com/NixOS/nixpkgs/pull/174875 .
