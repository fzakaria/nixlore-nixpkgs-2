From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GDM: can't launch a wayland session while using NVIDIA's proprietary driver
Date: Mon, 03 Jan 2022 16:57:17 +0000
Message-ID: <153355.c1004223791@nixpkgs.nixlore.dev>
In-Reply-To: <153355@nixpkgs.nixlore.dev>
References: <153355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153355#issuecomment-1004223791
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, thanks for logs, athough they do not reveal that much.
Can you try to get the logs with:
`services.xserver.displayManager.gdm.debug = true;`
