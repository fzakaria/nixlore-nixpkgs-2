From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vtk: 9.2.2 -> 9.2.5
Date: Mon, 30 Jan 2023 04:25:51 +0000
Message-ID: <212488.c1407978639@nixpkgs.nixlore.dev>
In-Reply-To: <212488@nixpkgs.nixlore.dev>
References: <212488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212488#issuecomment-1407978639
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The `mayavi` issue appears to be because `python311Packages.apptools` is broken ; the `sfepy` issue is because `mpi4py` is broken, and `pyvista` build on x64-NixOS so I'm not sure what the issue is on OS X.

`mpi4py` is only broken on x86_64-linux, so the issue is elsewhere. Anyway, `sfepy` and `pyvista` look [quite flaky on Hydra](https://hydra.nixos.org/job/nixpkgs/trunk/python310Packages.sfepy.aarch64-darwin), so I think it should be fine.
