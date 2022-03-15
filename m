From: "thanegill" <thanegill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tcpdump: Filter Darwin from supported platforms
Date: Tue, 15 Mar 2022 15:46:51 +0000
Message-ID: <163888.c1068144132@nixpkgs.nixlore.dev>
In-Reply-To: <163888@nixpkgs.nixlore.dev>
References: <163888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163888#issuecomment-1068144132
X-GitHub-Login: thanegill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@toonn The nixpkgs version.

```sh
user@hostname $ /nix/store/5zighym7f19rr5mz6iqdszqn7a2myy78-tcpdump-4.99.1/bin/tcpdump -n -i en0 icmp    
tcpdump: verbose output suppressed, use -v[v]... for full protocol decode
listening on en0, link-type EN10MB (Ethernet), snapshot length 262144 bytes
08:44:01.227366 IP 10.1.0.45 > 8.8.8.8: ICMP echo request, id 30616, seq 0, length 64
08:44:01.255039 IP 8.8.8.8 > 10.1.0.45: ICMP echo reply, id 30616, seq 0, length 64
08:44:02.232427 IP 10.1.0.45 > 8.8.8.8: ICMP echo request, id 30616, seq 1, length 64
08:44:02.257805 IP 8.8.8.8 > 10.1.0.45: ICMP echo reply, id 30616, seq 1, length 64
08:44:03.237565 IP 10.1.0.45 > 8.8.8.8: ICMP echo request, id 30616, seq 2, length 64
08:44:03.263819 IP 8.8.8.8 > 10.1.0.45: ICMP echo reply, id 30616, seq 2, length 64
08:44:04.242696 IP 10.1.0.45 > 8.8.8.8: ICMP echo request, id 30616, seq 3, length 64
08:44:04.257694 IP 8.8.8.8 > 10.1.0.45: ICMP echo reply, id 30616, seq 3, length 64
08:44:05.247859 IP 10.1.0.45 > 8.8.8.8: ICMP echo request, id 30616, seq 4, length 64
08:44:05.264311 IP 8.8.8.8 > 10.1.0.45: ICMP echo reply, id 30616, seq 4, length 64
08:44:06.253030 IP 10.1.0.45 > 8.8.8.8: ICMP echo request, id 30616, seq 5, length 64
08:44:06.279394 IP 8.8.8.8 > 10.1.0.45: ICMP echo reply, id 30616, seq 5, length 64
^C
12 packets captured
110 packets received by filter
0 packets dropped by kernel
user@hostname $ uname -a
Darwin hostname 20.6.0 Darwin Kernel Version 20.6.0: Wed Jan 12 22:22:45 PST 2022; root:xnu-7195.141.19~2/RELEASE_ARM64_T8101 x86_64 i386 Darwin
```
