From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Alacritty does not start when using nvidia Wayland
Date: Sat, 01 Jan 2022 03:48:41 +0000
Message-ID: <148000.c1003497422@nixpkgs.nixlore.dev>
In-Reply-To: <148000@nixpkgs.nixlore.dev>
References: <148000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148000#issuecomment-1003497422
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Might be something to do with `libnvidia-vulkan-producer.so`, that was also needed here: https://github.com/NVIDIA/egl-wayland/issues/34#issuecomment-953176437
