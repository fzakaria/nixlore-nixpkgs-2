From: "avanderbergh" <avanderbergh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `expressvpn` is not able to connect
Date: Sat, 27 May 2023 12:04:33 +0000
Message-ID: <210439.c1565373589@nixpkgs.nixlore.dev>
In-Reply-To: <210439@nixpkgs.nixlore.dev>
References: <210439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210439#issuecomment-1565373589
X-GitHub-Login: avanderbergh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's what I get when trying to connect:
```
May 27 14:01:24 hermes expressvpnd[63286]: /etc/ OPEN ld.so.cache
May 27 14:01:24 hermes expressvpnd[64546]: cp: cannot create regular file '/host/etc/resolv.conf': No such file or directory
May 27 14:01:26 hermes NetworkManager[1212]: <warn>  [1685188886.5514] platform-linux: do-add-ip6-address[3: fe80::b20e:1416:828f:db6a]: failure 13 (Permission denied)
May 27 14:01:28 hermes NetworkManager[1212]: <warn>  [1685188888.5544] platform-linux: do-add-ip6-address[3: fe80::858b:230f:395e:2b82]: failure 13 (Permission denied)
May 27 14:01:30 hermes NetworkManager[1212]: <warn>  [1685188890.5569] platform-linux: do-add-ip6-address[3: fe80::c0fc:f07b:4586:3822]: failure 13 (Permission denied)
May 27 14:01:32 hermes NetworkManager[1212]: <warn>  [1685188892.5588] platform-linux: do-add-ip6-address[3: fe80::f86e:1d46:fe31:f74a]: failure 13 (Permission denied)
May 27 14:01:34 hermes NetworkManager[1212]: <warn>  [1685188894.5610] ipv6ll[4455ab5b2f3f4da8,ifindex=3]: changed: no IPv6 link local address to retry after Duplicate Address Detection failures (back off)
```
