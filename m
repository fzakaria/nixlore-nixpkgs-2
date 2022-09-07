From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vtk: switch to vtk_9
Date: Wed, 07 Sep 2022 02:09:55 +0000
Message-ID: <178367.c1238827254@nixpkgs.nixlore.dev>
In-Reply-To: <178367@nixpkgs.nixlore.dev>
References: <178367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178367#issuecomment-1238827254
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems `libX11` and `libGL` should be propagated from `vtk_9` since in my experiments, any package depending on `vtk_9` (but not `vtk_8`) without these inputs will fail during `cmakeConfigurePhase`.  (`f3d` being a typical example.)
