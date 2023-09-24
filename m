From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS hangs after shutdown/restart
Date: Sun, 24 Sep 2023 16:02:32 +0000
Message-ID: <249388.c1732604434@nixpkgs.nixlore.dev>
In-Reply-To: <249388@nixpkgs.nixlore.dev>
References: <249388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249388#issuecomment-1732604434
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> - Intel i7-8700K 
> - Nvidia GTX 1080 Ti
> - Using the proprietary Nvidia driver
> - NixOS 23.05

Data point: With this hardware, `reboot=acpi` fixed the issue for me.
