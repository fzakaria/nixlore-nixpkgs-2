From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The screen backlight of my laptop cannot be changed using nvidia and gnome wayland
Date: Wed, 29 Sep 2021 16:05:34 +0000
Message-ID: <139627.c930318037@nixpkgs.nixlore.dev>
In-Reply-To: <139627@nixpkgs.nixlore.dev>
References: <139627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139627#issuecomment-930318037
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

try
```
boot.kernelParams = [ "nvidia.NVreg_EnableBacklightHandler=1" ];
```
