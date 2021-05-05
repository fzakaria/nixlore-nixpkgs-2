From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sudo: add option execWheelOnly
Date: Wed, 05 May 2021 11:21:46 +0000
Message-ID: <121791.c832610847@nixpkgs.nixlore.dev>
In-Reply-To: <121791@nixpkgs.nixlore.dev>
References: <121791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121791#issuecomment-832610847
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I forgot to mention that sudo will set the group to root automatically:
```
[rschuetz@kurt:~]$ sudo -i

[root@kurt:~]# id
uid=0(root) gid=0(root) groups=0(root)
```
