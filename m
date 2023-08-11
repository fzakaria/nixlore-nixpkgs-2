From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: QGIS
Date: Fri, 11 Aug 2023 09:29:38 +0000
Message-ID: <248239.c1674456062@nixpkgs.nixlore.dev>
In-Reply-To: <248239@nixpkgs.nixlore.dev>
References: <248239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248239#issuecomment-1674456062
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@timlinux This is how you can add environment variables for the runtime:

https://github.com/NixOS/nixpkgs/blob/7eefa92432ad9234b349f943e02285643ca70445/pkgs/applications/graphics/pixinsight/default.nix#L111
