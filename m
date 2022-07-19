From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How do i use iptables legacy
Date: Tue, 19 Jul 2022 09:06:44 +0000
Message-ID: <179741.c1188796132@nixpkgs.nixlore.dev>
In-Reply-To: <179741@nixpkgs.nixlore.dev>
References: <179741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179741#issuecomment-1188796132
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Need to test, but I think you can use:

```
networking.nftables.enable = false;
networking.firewall.package = pkgs.iptables-legacy;
```

NOTE: You may need to reboot.
