From: "baduhai" <baduhai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mesa: using a newer mesa version for drivers crashes DEs under wayland
Date: Wed, 05 Apr 2023 14:54:02 +0000
Message-ID: <223729.c1497628212@nixpkgs.nixlore.dev>
In-Reply-To: <223729@nixpkgs.nixlore.dev>
References: <223729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223729#issuecomment-1497628212
X-GitHub-Login: baduhai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I run anything other than `hardware.opengl.mesaPackage = pkgs.mesa_22` Plasma Wayland doesn't work, I just get a black screen. This is reproducible both on my Ryzen desktop with an RX 6700X GPU, and my Intel laptop using the i5-10210U iGPU.
