From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/10]_rocm_and_hip:_4.3.1_=E2=86=92_4.5.2?=
Date: Wed, 22 Dec 2021 17:46:06 +0000
Message-ID: <150767.c999756997@nixpkgs.nixlore.dev>
In-Reply-To: <150767@nixpkgs.nixlore.dev>
References: <150767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150767#issuecomment-999756997
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cachix has a free tier for open source projects, and it can be hooked into GitHub CI quite nicely. This is sloppy, but you can see [how it's used in the nixos-rocm overlay](https://github.com/acowley/nixos-rocm/blob/master/.github/workflows/main.yml) so that users don't have to build anything.

I've not set it up myself for a `nixpkgs` fork, so that could be an issue. But there is also the option to manually push store paths which would work for this case.

No matter: my small tests of `hip` and `OpenCL` ran properly, so I'm happy with this. If you're satisfied with the PR now, @Flakebi , and neither  @matthewbauer nor @lovesegfault chime in, I'll merge the PR later tonight.
