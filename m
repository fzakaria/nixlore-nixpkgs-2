From: "tfmoraes" <tfmoraes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add scipy and pyyaml to FreeCAD, fix vtk8 build on gcc10
Date: Wed, 06 Jan 2021 22:35:44 +0000
Message-ID: <108424.c755759358@nixpkgs.nixlore.dev>
In-Reply-To: <108424@nixpkgs.nixlore.dev>
References: <108424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108424#issuecomment-755759358
X-GitHub-Login: tfmoraes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ppenguin the same patch you have applied to vtk8 com compile with gcc10 you will have to apply to vtk7. I tested here and it works with vtk7. Debian is applying a similar patch to vtk7 https://salsa.debian.org/science-team/vtk7/-/blob/master/debian/patches/115_support-gcc10.patch
