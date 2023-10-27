From: "the-furry-hubofeverything" <the-furry-hubofeverything@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensubdiv: 3.5.1 -> 3.6.0
Date: Fri, 27 Oct 2023 21:16:24 +0000
Message-ID: <260607.c1783521108@nixpkgs.nixlore.dev>
In-Reply-To: <260607@nixpkgs.nixlore.dev>
References: <260607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260607#issuecomment-1783521108
X-GitHub-Login: the-furry-hubofeverything
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Potential problem - [Blender](https://code.blender.org/2022/09/vfx-reference-platform-2023-2024/) is trying to track dependencies via the VFX reference platform (https://vfxplatform.com/), which lists 3.5.x for CY2023.

As per #257780, for current versions of Blender, 3.5.1 of opensubdiv is compatible, but in the future, different actively developed versions of blender might be dependent on two separate versions of the dependencies.
