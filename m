From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to use pipewire/jack with libvirtd
Date: Mon, 03 Jan 2022 23:43:48 +0000
Message-ID: <149862.c1004431158@nixpkgs.nixlore.dev>
In-Reply-To: <149862@nixpkgs.nixlore.dev>
References: <149862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/149862#issuecomment-1004431158
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It works with ``<qemu:env name="LD_LIBRARY_PATH" value="$LD_LIBRARY_PATH:/run/current-system/sw/lib/pipewire"/>``!!!
Hallelujah!
