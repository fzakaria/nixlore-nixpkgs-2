From: "elzorrorebelde" <elzorrorebelde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Won't boot when root on raid0 with `boot.initrd.systemd=true`
Date: Tue, 12 Dec 2023 00:33:11 +0000
Message-ID: <199551.c1851115975@nixpkgs.nixlore.dev>
In-Reply-To: <199551@nixpkgs.nixlore.dev>
References: <199551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199551#issuecomment-1851115975
X-GitHub-Login: elzorrorebelde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nvm, it was because I had this line `environment.etc = { "mdadm.conf".text = raid0; };` duplicating the contents of `/etc/mdadm.conf`
