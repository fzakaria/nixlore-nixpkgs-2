From: "tfmoraes" <tfmoraes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nvidia: fix egl-wayland loading
Date: Sun, 24 Oct 2021 23:20:54 +0000
Message-ID: <139354.c950414855@nixpkgs.nixlore.dev>
In-Reply-To: <139354@nixpkgs.nixlore.dev>
References: <139354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139354#issuecomment-950414855
X-GitHub-Login: tfmoraes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@colemickens I installed the Nvidia 495 driver in a Ubuntu 21.10 VM. It install the GBM backend in this location `/usr/lib/x86_64-linux-gnu/gbm/nvidia-drm_gbm.so`. It's a link to `/usr/lib/x86_64-linux-gnu/libnvidia-allocator.so.1`.
