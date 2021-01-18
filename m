From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mayavi: 4.7.1 -> 4.7.2; vtk -> vtk_9
Date: Mon, 18 Jan 2021 17:14:11 +0000
Message-ID: <97602.c762377037@nixpkgs.nixlore.dev>
In-Reply-To: <97602@nixpkgs.nixlore.dev>
References: <97602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97602#issuecomment-762377037
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've rebased onto master and resolved merge conflicts due to VTK expression refactoring.  I've left the `disabledIf isPy2k` for now.

I also removed vtk_7 and vtk_8 from the Python package set since nothing in the tree uses them and they're expensive to build.
