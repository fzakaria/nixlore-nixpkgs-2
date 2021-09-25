From: "benneti" <benneti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: networking.tempAddresses = "disabled" and networking.networkmanager
Date: Sat, 25 Sep 2021 16:11:50 +0000
Message-ID: <139306.c927143036@nixpkgs.nixlore.dev>
In-Reply-To: <139306@nixpkgs.nixlore.dev>
References: <139306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139306#issuecomment-927143036
X-GitHub-Login: benneti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

oh yeah, lots of 
```
 Sep 25 17:39:30 HOSTNAME sudo[3524]:  USERNAME : TTY=pts/0 ; PWD=/home/USERNAME ; USER=root ; COMMAND=/n
 ix/store/wv35g5lff84rray15zlzarcqi9fxzz84-bash-4.4-p23/bin/sh -c echo 2 > /proc/sys/net/ipv6/conf/INTERFACE/use_tempaddr
```
for INTERFACES I actually use and do not use
