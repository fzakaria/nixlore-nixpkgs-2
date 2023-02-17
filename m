From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] embree, openimagedenoise: Fix build failure due to TBB split
Date: Fri, 17 Feb 2023 21:07:25 +0000
Message-ID: <216844.c1435268672@nixpkgs.nixlore.dev>
In-Reply-To: <216844@nixpkgs.nixlore.dev>
References: <216844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216844#issuecomment-1435268672
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 216844` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- openimagedenoise_1_2_x

  5 packages built:

- blender
- blender-hip
- embree
- openimagedenoise
- python310Packages.bpycv

openimagedenoise_1_2_x issue unrelated. was already broken before (https://github.com/NixOS/nixpkgs/issues/216870)
