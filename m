From: "Sciencentistguy" <Sciencentistguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tailscaled: running out of file descriptors on NixOS
Date: Sun, 26 Jun 2022 09:48:57 +0000
Message-ID: <177511.c1166473888@nixpkgs.nixlore.dev>
In-Reply-To: <177511@nixpkgs.nixlore.dev>
References: <177511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177511#issuecomment-1166473888
X-GitHub-Login: Sciencentistguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated to `1.26`, still seeing the issue, however the log is different:
```
Jun 26 10:47:15 chronos tailscaled[1895]: dns udp query: request queue full
Jun 26 10:47:15 chronos tailscaled[1895]: [RATELIMIT] format("dns udp query: %v")
Jun 26 10:47:24 chronos tailscaled[1895]: [RATELIMIT] format("dns udp query: %v") (15 dropped)
Jun 26 10:47:24 chronos tailscaled[1895]: dns udp query: request queue full
Jun 26 10:47:24 chronos tailscaled[1895]: dns udp query: request queue full
Jun 26 10:47:24 chronos tailscaled[1895]: [RATELIMIT] format("dns udp query: %v")
Jun 26 10:47:37 chronos tailscaled[1895]: [RATELIMIT] format("dns udp query: %v") (26 dropped)
Jun 26 10:47:37 chronos tailscaled[1895]: dns udp query: request queue full
Jun 26 10:47:37 chronos tailscaled[1895]: dns udp query: request queue full
Jun 26 10:47:37 chronos tailscaled[1895]: [RATELIMIT] format("dns udp query: %v")
```
