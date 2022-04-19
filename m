From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia-vaapi-driver requires kernel modesetting
Date: Tue, 19 Apr 2022 01:35:03 +0000
Message-ID: <169245.c1101907531@nixpkgs.nixlore.dev>
In-Reply-To: <169245@nixpkgs.nixlore.dev>
References: <169245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169245#issuecomment-1101907531
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to https://forums.developer.nvidia.com/t/understanding-nvidia-drm-modeset-1-nvidia-linux-driver-modesetting/204068/5 this doesn't look like it would be too detrimental to just have enabled by default. SLI is pretty rare these days.

The safer option would be to conditionally add the vaapi drivers if modesetting is true
