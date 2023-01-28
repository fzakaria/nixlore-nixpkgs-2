From: "arachnist" <arachnist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_restool:_20.12_=E2=86=92_2.4?=
Date: Sat, 28 Jan 2023 12:19:03 +0000
Message-ID: <182203.c1407387435@nixpkgs.nixlore.dev>
In-Reply-To: <182203@nixpkgs.nixlore.dev>
References: <182203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182203#issuecomment-1407387435
X-GitHub-Login: arachnist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just had to go back to version 20.12 (didn't reboot in a long while…), because 2.4 broke `ls-listni` and `ls-addni` on my honeycomb. The commands from 2.4 just return:
```shell
[nix-shell:~]# ls-listni
MC error: Unsupported operation (status 0xb)
MC error: Unsupported operation (status 0xb)
dprc.1/dpni.4 (interface: eth4)
MC error: Unsupported operation (status 0xb)
MC error: Unsupported operation (status 0xb)
dprc.1/dpni.3 (interface: eth3)
MC error: Unsupported operation (status 0xb)
MC error: Unsupported operation (status 0xb)
dprc.1/dpni.2 (interface: eth2)
MC error: Unsupported operation (status 0xb)
MC error: Unsupported operation (status 0xb)
dprc.1/dpni.1 (interface: eth1)
MC error: Unsupported operation (status 0xb)
MC error: Unsupported operation (status 0xb)
dprc.1/dpni.0 (interface: eth0)
```
