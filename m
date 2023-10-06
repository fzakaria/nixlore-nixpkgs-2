From: "NovaViper" <NovaViper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/howdy: init
Date: Fri, 06 Oct 2023 16:52:15 +0000
Message-ID: <216245.c1751103979@nixpkgs.nixlore.dev>
In-Reply-To: <216245@nixpkgs.nixlore.dev>
References: <216245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216245#issuecomment-1751103979
X-GitHub-Login: NovaViper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @NovaViper can you check whether the desktop item works now?

Was just getting ready to test it but the assertion for the kernel module seems to be bugged. I have the `v4l2loopback` package under `boot.extraModulePackages` but it still says that I'm using `boot.kernelModules`.
