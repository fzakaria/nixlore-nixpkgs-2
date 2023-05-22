From: "mikroskeem" <mikroskeem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: docker run --add-host=NAME:host-gateway does not work
Date: Mon, 22 May 2023 18:24:51 +0000
Message-ID: <211124.c1557693880@nixpkgs.nixlore.dev>
In-Reply-To: <211124@nixpkgs.nixlore.dev>
References: <211124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211124#issuecomment-1557693880
X-GitHub-Login: mikroskeem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does this issue still appear?

Built a system using `nixos-22.11` channel (7dc71aef32e8faf065cb171700792cf8a65c152d), Docker version `20.10.21`, and I couldn't reproduce this:

```
[root@docker-playground:~]# docker run --rm -ti --add-host=test:host-gateway ubuntu:latest
root@f5913104e560:/# cat /etc/hosts
127.0.0.1	localhost
::1	localhost ip6-localhost ip6-loopback
fe00::0	ip6-localnet
ff00::0	ip6-mcastprefix
ff02::1	ip6-allnodes
ff02::2	ip6-allrouters
172.17.0.1	test
172.17.0.2	f5913104e560
```
