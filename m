From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] osl: 1.10.9 -> 1.11.17.0
Date: Sat, 23 Jul 2022 12:07:09 +0000
Message-ID: <182559.c1193114888@nixpkgs.nixlore.dev>
In-Reply-To: <182559@nixpkgs.nixlore.dev>
References: <182559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182559#issuecomment-1193114888
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 182559` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- appleseed (python310Packages.appleseed)
- python39Packages.appleseed

  6 packages built:

- blender
- opencolorio
- openimageio2
- osl
- python310Packages.bpycv
- python39Packages.bpycv

appleseed fails because of the boost issue.
