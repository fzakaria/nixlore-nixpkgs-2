From: "contrun" <contrun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dnsproxy: 0.43.1 -> 0.44.0
Date: Wed, 07 Sep 2022 00:50:06 +0000
Message-ID: <189441.r1098396786@nixpkgs.nixlore.dev>
In-Reply-To: <189441@nixpkgs.nixlore.dev>
References: <189441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189441#pullrequestreview-1098396786
X-GitHub-Login: contrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

It works.

```
[nix-shell:~/.cache/nixpkgs-review/pr-189441]$ ./results/dnsproxy/bin/dnsproxy -u 8.8.8.8 -p5533
2022/09/07 08:49:15 [info] Starting dnsproxy 0.44.0
2022/09/07 08:49:15 [info] Starting the DNS proxy server
2022/09/07 08:49:15 [info] Creating the UDP server socket
2022/09/07 08:49:15 [info] Listening to udp://[::]:5533
2022/09/07 08:49:15 [info] Creating a TCP server socket
2022/09/07 08:49:15 [info] Listening to tcp://[::]:5533
2022/09/07 08:49:15 [info] Entering the UDP listener loop on [::]:5533
2022/09/07 08:49:15 [info] Entering the tcp listener loop on [::]:5533
```

Reviewed-by: contrun <contrun@users.noreply.github.com>
