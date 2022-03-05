From: "contrun" <contrun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dnsproxy: 0.41.2 -> 0.41.3
Date: Sat, 05 Mar 2022 09:10:58 +0000
Message-ID: <162449.r900937514@nixpkgs.nixlore.dev>
In-Reply-To: <162449@nixpkgs.nixlore.dev>
References: <162449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162449#pullrequestreview-900937514
X-GitHub-Login: contrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

It works.


```
./results/dnsproxy/bin/dnsproxy -u 1.1.1.1 -p 1053
2022/03/05 17:09:47 [info] Starting dnsproxy 0.41.3
2022/03/05 17:09:47 [info] Starting the DNS proxy server
2022/03/05 17:09:47 [info] Creating the UDP server socket
2022/03/05 17:09:47 [info] Listening to udp://[::]:1053
2022/03/05 17:09:47 [info] Creating a TCP server socket
2022/03/05 17:09:47 [info] Listening to tcp://[::]:1053
2022/03/05 17:09:47 [info] Entering the UDP listener loop on [::]:1053
2022/03/05 17:09:47 [info] Entering the tcp listener loop on [::]:1053
```

Reviewed-by: contrun <contrun@users.noreply.github.com>
