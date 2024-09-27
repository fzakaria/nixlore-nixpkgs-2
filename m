From: "tim-tx" <tim-tx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cannot find a GRUB drive for /dev/sda1. Check your device.map.
Date: Fri, 27 Sep 2024 12:50:02 +0000
Message-ID: <227296.c2379208544@nixpkgs.nixlore.dev>
In-Reply-To: <227296@nixpkgs.nixlore.dev>
References: <227296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227296#issuecomment-2379208544
X-GitHub-Login: tim-tx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into this when accidentally trying to deploy to host A a configuration for host B. The GRUB device/partition in the error indeed did not exist on host A.
