From: "wkral" <wkral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Under QEMU 6.1 sway does not recognize virtio-gpu as a hardware renderer
Date: Mon, 16 May 2022 18:50:01 +0000
Message-ID: <144320.c1128018245@nixpkgs.nixlore.dev>
In-Reply-To: <144320@nixpkgs.nixlore.dev>
References: <144320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144320#issuecomment-1128018245
X-GitHub-Login: wkral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to work now with version qemu 7.0.0 and using the `-device virtio-vga-gl` and removing `-vga virtio` arguments. Might have worked in versions prior to this, but this is first time I was able to get it to work.
