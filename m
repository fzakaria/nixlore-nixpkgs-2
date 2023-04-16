From: "GrabbenD" <GrabbenD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [NVIDIA] Missing hardware acceleration libraries (Wayland)?
Date: Sun, 16 Apr 2023 13:49:11 +0000
Message-ID: <224332.c1510386473@nixpkgs.nixlore.dev>
In-Reply-To: <224332@nixpkgs.nixlore.dev>
References: <224332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224332#issuecomment-1510386473
X-GitHub-Login: GrabbenD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@PedroHLC Nice findings! The bisect could be very helpful if `nvidia_drv_video.so` worked before.

I don't know if this is related to the MESA errors in Chromium from above but reverting to Nvidia 470 driver actually works for a lot of people who want to use hardware accelerated OpenGL with VirtIO display driver in QEMU for a Windows VM. Although I'm suck with 5xx drivers since I have a newer GPU (3080 Ti)
