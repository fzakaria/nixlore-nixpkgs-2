From: "Guekka" <Guekka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vcpkg: init at 2023.10.19
Date: Fri, 10 Nov 2023 20:03:07 +0000
Message-ID: <251465.c1806364427@nixpkgs.nixlore.dev>
In-Reply-To: <251465@nixpkgs.nixlore.dev>
References: <251465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251465#issuecomment-1806364427
X-GitHub-Login: Guekka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For now I would leave the failing packages as is. As far as I understood the patching system made it possible to ignore certain packages when attempting to install it, but it would simply result in CMake failing to find the packages in many projects since system packages are disabled by default when using vcpkg in manifest mode.

Unless I'm mistaken, using the Nix Qt + ignoring vcpkg Qt worked correctly on my side

> In the case where vcpkg cannot install a particular dependency, I think per project package overrides would be the way to go.

That's exactly my point, but how? What toggle do we leave to the user?
