From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kube3d: 4.4.3 -> 4.4.4
Date: Thu, 20 May 2021 08:50:28 +0000
Message-ID: <123699.c844875910@nixpkgs.nixlore.dev>
In-Reply-To: <123699@nixpkgs.nixlore.dev>
References: <123699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123699#issuecomment-844875910
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm going to need some lines above that to better understand where in the code that error appeared.

The long and the short of it is probably going to be Podman isn't supported yet by k3d: https://github.com/rancher/k3d/issues/84

You could try disable the init cgroupsv2 fix that has been default turned on (by doing `K3D_FIX_CGROUPV2=false`) if it worked for previous versions, but if it's never worked before with k3d + podman for you then that k3d issue is the best place to follow for updates
