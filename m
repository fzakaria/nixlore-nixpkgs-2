From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xfsprogs: 6.4.0 -> 6.6.0
Date: Fri, 13 Oct 2023 16:00:08 +0000
Message-ID: <260867.c1761750584@nixpkgs.nixlore.dev>
In-Reply-To: <260867@nixpkgs.nixlore.dev>
References: <260867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260867#issuecomment-1761750584
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The installer test seems to hang like this:
```
boot-after-install:   To debug, enter the VM and run 'systemctl status backdoor.service'.
boot-after-install: Guest root shell did not produce any data yet...
boot-after-install:   To debug, enter the VM and run 'systemctl status backdoor.service'.
boot-after-install: Guest root shell did not produce any data yet...
boot-after-install:   To debug, enter the VM and run 'systemctl status backdoor.service'.
```
