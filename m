From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.vtk_9 not building
Date: Fri, 01 Jan 2021 10:49:38 +0000
Message-ID: <108070.c753300633@nixpkgs.nixlore.dev>
In-Reply-To: <108070@nixpkgs.nixlore.dev>
References: <108070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108070#issuecomment-753300633
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pfff, you have an overlay. Remove it, because `python3.pkgs.vtk_9` exists on master already.
