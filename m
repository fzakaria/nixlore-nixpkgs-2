From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: Enable smbd support by default.
Date: Tue, 23 Feb 2021 17:26:33 +0000
Message-ID: <114064.c784369030@nixpkgs.nixlore.dev>
In-Reply-To: <114064@nixpkgs.nixlore.dev>
References: <114064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114064#issuecomment-784369030
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes, that pulls non-samba version. Only `qemu_full` has samba and ceph support built-in.

@bb2020 is it safe to use that instead of the `kvm` package, or am I at risk of not having it hardware-accelerated then?
