From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] obs-studio: 27.0.1 -> 27.2.0
Date: Thu, 17 Feb 2022 02:24:41 +0000
Message-ID: <152697.r885356575@nixpkgs.nixlore.dev>
In-Reply-To: <152697@nixpkgs.nixlore.dev>
References: <152697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152697#pullrequestreview-885356575
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good to me :blush:

The build failure is from `requireFile`, so unrelated

Result of `nixpkgs-review pr 152697` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- obs-studio-plugins.obs-ndi

  9 packages built:

- libcef
- obs-studio
- obs-studio-plugins.looking-glass-obs
- obs-studio-plugins.obs-gstreamer
- obs-studio-plugins.obs-move-transition
- obs-studio-plugins.obs-multi-rtmp
- obs-studio-plugins.obs-nvfbc
- obs-studio-plugins.obs-websocket
- obs-studio-plugins.wlrobs

Reviewed-by: IvarWithoutBones <IvarWithoutBones@users.noreply.github.com>
