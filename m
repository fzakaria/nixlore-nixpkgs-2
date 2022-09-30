From: "danderson" <danderson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: super-slicer 3D rendering broken in unstable
Date: Fri, 30 Sep 2022 02:21:07 +0000
Message-ID: <193135.c1263026916@nixpkgs.nixlore.dev>
In-Reply-To: <193135@nixpkgs.nixlore.dev>
References: <193135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/193135#issuecomment-1263026916
X-GitHub-Login: danderson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sounds reasonable to me. As you say this should be a temporary problem and I couldn't find anything but slic3r derivatives reporting this issue, so I'll prepare a PR that parameterizes the wxwidgets derivation and fixes up super-slicer in all-packages.nix.
