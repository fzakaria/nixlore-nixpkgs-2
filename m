From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] perlPackages.Mojolicious: 8.71 -> 9.10
Date: Wed, 24 Feb 2021 12:04:21 +0000
Message-ID: <114065.c785029260@nixpkgs.nixlore.dev>
In-Reply-To: <114065@nixpkgs.nixlore.dev>
References: <114065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114065#issuecomment-785029260
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @SuperSandro2000 thanks, looks like a general `ld` issue on macOS though? `perlPackages.perlIOLayers` wasn't changed so not sure what happened there.

Maybe it mixes up clang and ld. I have seen that flag multiple in combination with clang but not ld. Making the package broken on darwin would also be okay for me.
