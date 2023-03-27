From: "andrevmatos" <andrevmatos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: KDE Plasma Wayland not launching with Mesa 23
Date: Mon, 27 Mar 2023 09:53:06 +0000
Message-ID: <223331.c1484843842@nixpkgs.nixlore.dev>
In-Reply-To: <223331@nixpkgs.nixlore.dev>
References: <223331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223331#issuecomment-1484843842
X-GitHub-Login: andrevmatos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm also experiencing this. Screen just freezes black when launching kde plasma wayland from terminal on my Rembrandt 680M APU.
The workaround for now is to rollback to mesa 22 with `hardware.opengl.mesaPackage = pkgs.mesa_22;`
