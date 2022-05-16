From: "gbtb" <gbtb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dotnetCorePackages.sdk_3_1: fails to build in latest unstable
Date: Mon, 16 May 2022 13:06:21 +0000
Message-ID: <173188.c1127648931@nixpkgs.nixlore.dev>
In-Reply-To: <173188@nixpkgs.nixlore.dev>
References: <173188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/173188#issuecomment-1127648931
X-GitHub-Login: gbtb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi. This build error was [fixed couple of days ago](https://github.com/NixOS/nixpkgs/pull/172335).
I don't know exactly how things flow from master to unstable channel, but from my experience it usually takes couple of days. You should try to `nix-channel --update` and see if it works. If it won't, then just wait a bit :)
