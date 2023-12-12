From: "elzorrorebelde" <elzorrorebelde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Won't boot when root on raid0 with `boot.initrd.systemd=true`
Date: Tue, 12 Dec 2023 00:01:17 +0000
Message-ID: <199551.c1851087942@nixpkgs.nixlore.dev>
In-Reply-To: <199551@nixpkgs.nixlore.dev>
References: <199551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199551#issuecomment-1851087942
X-GitHub-Login: elzorrorebelde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems to work just fine for me now with `stateVersion 23.11` and `boot.swraid.enable = true`.

it broke for me, coming from `23.05` I have /var on a RAID device

![image](https://github.com/NixOS/nixpkgs/assets/1055216/a30f62e8-7f28-4763-b0a8-8bbbd66d4796)
