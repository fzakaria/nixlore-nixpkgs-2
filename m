From: "mannp" <mannp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: broadcom-sta fails to build
Date: Mon, 28 Mar 2022 19:10:19 +0000
Message-ID: <166035.c1081034076@nixpkgs.nixlore.dev>
In-Reply-To: <166035@nixpkgs.nixlore.dev>
References: <166035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166035#issuecomment-1081034076
X-GitHub-Login: mannp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same issue for me on 3 machines.

The odd thing, the issue still remains after a temp fix of;

`    kernelPackages = pkgs.linuxPackages_5_16;`
