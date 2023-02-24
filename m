From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tbb: Split into tbb_2020_3 and tbb_2021_8
Date: Fri, 24 Feb 2023 02:29:42 +0000
Message-ID: <217585.c1442709555@nixpkgs.nixlore.dev>
In-Reply-To: <217585@nixpkgs.nixlore.dev>
References: <217585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217585#issuecomment-1442709555
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 217585` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- openimagedenoise_1_2_x (was broken before https://github.com/NixOS/nixpkgs/issues/216870)

  22 packages built:

- blender
- bowtie2
- cloudcompare
- easyeffects
- embree
- embree2
- ikos
- mirtk
- opencascade
- openimagedenoise
- openturns
- openvdb
- openvino
- osrm-backend
- pagmo2
- paraview
- potreeconverter
- prusa-slicer
- sysdig
- tiledb
- tracy
- vcmi

Built packages where tbb is a direct dependency.

I have run one binary if the package contain any. No crash except easyeffects, but that is expected (https://github.com/NixOS/nixpkgs/issues/217972).
