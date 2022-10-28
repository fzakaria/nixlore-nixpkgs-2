From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] spice: darwin support
Date: Fri, 28 Oct 2022 11:13:39 +0000
Message-ID: <198257.c1294868775@nixpkgs.nixlore.dev>
In-Reply-To: <198257@nixpkgs.nixlore.dev>
References: <198257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198257#issuecomment-1294868775
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[QXL](https://gitlab.com/qemu-project/qemu/-/issues/1284) and [spice-app](https://gitlab.com/qemu-project/qemu/-/issues/1285) seem to be broken but you can manually start qemu with `-spice port=5900,disable-ticketing` and attach `remote-viewer spice://127.0.0.1:5900` to verify that SPICE works.
