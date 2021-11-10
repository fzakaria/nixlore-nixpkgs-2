From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] mesa: /run/opengl-driver in gbm-backend-paths
Date: Wed, 10 Nov 2021 23:13:42 +0000
Message-ID: <145319.c965828650@nixpkgs.nixlore.dev>
In-Reply-To: <145319@nixpkgs.nixlore.dev>
References: <145319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145319#issuecomment-965828650
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

and after merging the nvidia egl fix PR, this is the case, completing the picture:

```
~
❯ ls -al /run/opengl-driver/lib/gbm
total 8
dr-xr-xr-x 2 root root 4096 Dec 31  1969 .
dr-xr-xr-x 5 root root 4096 Dec 31  1969 ..
lrwxrwxrwx 1 root root   32 Dec 31  1969 nvidia-drm_gbm.so -> ../libnvidia-allocator.so.495.44
```
