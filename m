From: "Jacoby6000" <Jacoby6000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixos 22.05 GUI installer's manual partition creation is ... broken
Date: Mon, 19 Aug 2024 12:21:49 +0000
Message-ID: <175608.c2296444318@nixpkgs.nixlore.dev>
In-Reply-To: <175608@nixpkgs.nixlore.dev>
References: <175608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175608#issuecomment-2296444318
X-GitHub-Login: Jacoby6000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is anybody working on this or can suggest any workaround?

Manually partition your drives on the CLI, don't use the installer to format new partitions. Set boot flags and mount points in the installer. 

That worked for me a few months ago
