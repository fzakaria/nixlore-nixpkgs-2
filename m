From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkmanager: remove redundant ipv6.ip6-privacy
Date: Thu, 18 Nov 2021 23:29:23 +0000
Message-ID: <139337.c973433724@nixpkgs.nixlore.dev>
In-Reply-To: <139337@nixpkgs.nixlore.dev>
References: <139337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139337#issuecomment-973433724
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@benneti please test, i think its fixed now. 

https://man.archlinux.org/man/NetworkManager.conf.5
```
ipv6.ip6-privacy
If ipv6.ip6-privacy is unset, use the content of "/proc/sys/net/ipv6/conf/default/use_tempaddr" as last fallback.
```
