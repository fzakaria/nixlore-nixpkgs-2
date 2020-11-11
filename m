From: "pstn" <pstn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wine{Unstable,Staging}: 5.20 -> 5.21 / wineStable: 5.0.2 -> 5.0.3 / airwave: mark as broken
Date: Wed, 11 Nov 2020 16:30:31 +0000
Message-ID: <103233.c725523493@nixpkgs.nixlore.dev>
In-Reply-To: <103233@nixpkgs.nixlore.dev>
References: <103233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103233#issuecomment-725523493
X-GitHub-Login: pstn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Already tried that to no avail.
I had a closer look at airwave and it seems like it's looking for the files [aeffect.h aeffectx.h](https://github.com/psycha0s/airwave/blob/e44976c37dde1fa3d3293772c74ea91851ba6dd7/CMakeLists.txt#L61) and can't find them because they aren't in the archive any more. Since that project seems to be on life support anyway, I propose to not upgrade vst-sdk and mark airwave as broken since it can't be built any more if you don't happen to have the right files.
