From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OpenGL not working in Proton
Date: Sun, 10 Jul 2022 14:11:51 +0000
Message-ID: <148483.c1179736752@nixpkgs.nixlore.dev>
In-Reply-To: <148483@nixpkgs.nixlore.dev>
References: <148483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148483#issuecomment-1179736752
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Other than confirming the problem, there is another issue with both Proton ~and regular Wine~: they are unable to use WineD3D (translation layer from Direct3D to OpenGL).
EDIT: Only Proton, not Wine.

You can test on Proton with by adding the launch options: `PROTON_USE_WINED3D=1 %command%`.
~You can test on Wine by... not installing DXVK (which is necessary because of this issue).~

Using an AMG iGPU with Mesa.
