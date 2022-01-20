From: "WesleyAC" <WesleyAC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ccache doesn't work for linux kernel
Date: Thu, 20 Jan 2022 12:45:16 +0000
Message-ID: <153343.c1017462966@nixpkgs.nixlore.dev>
In-Reply-To: <153343@nixpkgs.nixlore.dev>
References: <153343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153343#issuecomment-1017462966
X-GitHub-Login: WesleyAC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried setting `programs.ccache.packageNames = [ "linuxPackages_latest.kernel" ];` — that compiles, but unfortunately does not seem to actually cache the build artifacts :(
