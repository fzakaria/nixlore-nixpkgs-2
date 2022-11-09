From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Won't boot when root on raid0 with `boot.initrd.systemd=true`
Date: Wed, 09 Nov 2022 17:42:05 +0000
Message-ID: <199551.c1309113133@nixpkgs.nixlore.dev>
In-Reply-To: <199551@nixpkgs.nixlore.dev>
References: <199551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199551#issuecomment-1309113133
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

iirc this is a known issue/intended behavior. do you have `boot.initrd.services.swraid.enable = true;` set?
