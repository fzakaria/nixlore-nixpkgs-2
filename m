From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] cudaPackages: support multiple platforms
Date: Fri, 06 Oct 2023 19:52:48 +0000
Message-ID: <256324.c1751333021@nixpkgs.nixlore.dev>
In-Reply-To: <256324@nixpkgs.nixlore.dev>
References: <256324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256324#issuecomment-1751333021
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@infinisil so should `final` only be used for `callPackage`? That is, attribute names are computed ahead of time and then provided to the overlay, and the relevant packages are created inside the overlay? I had tried doing as much all inside of an overlay but got infinite recursion errors (I guess because the attribute names were created dynamically — I noticed it did work if I was able to specify them ahead of time).

I fear I may have misunderstood how to use overlays / extensions. Is there a Nix hour you’d recommend?
