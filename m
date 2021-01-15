From: "thornycrackers" <thornycrackers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [package request]: NordVPN
Date: Fri, 15 Jan 2021 02:21:00 +0000
Message-ID: <101864.c760600744@nixpkgs.nixlore.dev>
In-Reply-To: <101864@nixpkgs.nixlore.dev>
References: <101864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101864#issuecomment-760600744
X-GitHub-Login: thornycrackers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to get the code at the end of my last post working by disabling the built in firewall:

```
networking.firewall.enable = false;
```

and then adding `iptables` to my packages. I can only connect with nordlynx I wasn't able to figure out the issue with openvpn.
