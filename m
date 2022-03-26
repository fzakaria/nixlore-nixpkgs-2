From: "cortsf" <cortsf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wifi: Err_name_not_resolved when trying to connect to most domains
Date: Sat, 26 Mar 2022 22:09:10 +0000
Message-ID: <165884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/165884
X-GitHub-Login: cortsf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### 
After installing nixos (21.11, fresh install from iso) on a new disk, many domains fail to connect when using wifi instead of cable. This was already happening with my older nixos installation, but the command `sudo ifconfig enp8s0 down` was solving the problem back then. Later I think that it was turning dhcp off for enp8s0 in my configuration.nix file that solved the problem forever. On this new installation, none of those solutions works. 

```
$ ping google.com
PING google.com(2800:3f0:4002:805::200e (2800:3f0:4002:805::200e)) 56 data bytes
64 bytes from 2800:3f0:4002:805::200e (2800:3f0:4002:805::200e): icmp_seq=1 ttl=118 time=7.81 ms

$ ping duckduckgo.com
PING duckduckgo.com (191.235.123.80) 56(84) bytes of data.
From _gateway (192.168.88.1) icmp_seq=1 Destination Net Unreachable

```

### Expected behavior
Connect to all websites using wifi connection

---
GitHub: https://github.com/NixOS/nixpkgs/issues/165884
