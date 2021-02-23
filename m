From: "bb2020" <bb2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: Enable smbd support by default.
Date: Tue, 23 Feb 2021 17:34:40 +0000
Message-ID: <114064.c784374706@nixpkgs.nixlore.dev>
In-Reply-To: <114064@nixpkgs.nixlore.dev>
References: <114064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114064#issuecomment-784374706
X-GitHub-Login: bb2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is the same. `kvm` is just an alias for `qemu-host-cpu-only`. Hardware acceleration is actually determined by
`-machine accel=kvm` flag that you pass to `qemu`.
