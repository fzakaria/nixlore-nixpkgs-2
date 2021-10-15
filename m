From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidia_x11_beta: 470.42.01 -> 495.29.05
Date: Fri, 15 Oct 2021 07:09:35 +0000
Message-ID: <141685.c944054330@nixpkgs.nixlore.dev>
In-Reply-To: <141685@nixpkgs.nixlore.dev>
References: <141685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141685#issuecomment-944054330
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While this initially works, I think there's additional work for us to do, from the release notes:

> Added support for the GBM API. This adds the new symlink nvidia-drm_gbm.so pointing to the file libnvidia-allocator.so.VERSION to implement a GBM backend driver usable with the GBM loader from the Mesa project version 21.2 and above, as well as the files libnvidia-egl-gbm.so.1.1.0 and 15_nvidia_gbm.json, which implement EGL support for the GBM platform (EGL_KHR_platform_gbm).

I think this the so and json both probably require fixing-up so they actually install.
