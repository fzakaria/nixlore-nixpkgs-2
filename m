From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: The screen backlight of my laptop cannot be changed using nvidia and gnome wayland
Date: Wed, 29 Sep 2021 15:59:05 +0000
Message-ID: <139627.c930311953@nixpkgs.nixlore.dev>
In-Reply-To: <139627@nixpkgs.nixlore.dev>
References: <139627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139627#issuecomment-930311953
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# on nixos

```
Graphics:  Device-1: NVIDIA TU117M [GeForce GTX 1650 Mobile / Max-Q] vendor: Lenovo driver: nvidia v: 470.74 bus-ID: 01:00.0 
           chip-ID: 10de:1f91 
           Device-2: IMC Networks Integrated Camera type: USB driver: uvcvideo bus-ID: 1-8:2 chip-ID: 13d3:56ba 
           Display: wayland server: X.Org 1.21.1.2 compositor: gnome-shell driver: loaded: nvidia 
           note: n/a (using device driver) resolution: 3840x2160~60Hz s-dpi: 96 
           OpenGL: renderer: NVIDIA GeForce GTX 1650 with Max-Q Design/PCIe/SSE2 v: 4.6.0 NVIDIA 470.74 direct render: Yes 
```

# on gentoo

```
Graphics:  Device-1: NVIDIA TU117M [GeForce GTX 1650 Mobile / Max-Q] vendor: Lenovo driver: nvidia v: 470.74 bus-ID: 01:00.0 
           chip-ID: 10de:1f91 
           Device-2: IMC Networks Integrated Camera type: USB driver: uvcvideo bus-ID: 1-8:2 chip-ID: 13d3:56ba 
           Display: wayland server: X.Org 1.21.1.2 compositor: gnome-shell driver: loaded: nvidia unloaded: modesetting 
           alternate: fbdev,nouveau,nv,vesa resolution: 3840x2160~60Hz s-dpi: 96 
           OpenGL: renderer: NVIDIA GeForce GTX 1650 with Max-Q Design/PCIe/SSE2 v: 4.6.0 NVIDIA 470.74 direct render: Yes 
```
