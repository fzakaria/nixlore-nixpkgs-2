From: "contrun" <contrun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dnsproxy: 0.40.3 -> 0.40.5
Date: Tue, 25 Jan 2022 02:15:54 +0000
Message-ID: <156446.r861714833@nixpkgs.nixlore.dev>
In-Reply-To: <156446@nixpkgs.nixlore.dev>
References: <156446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156446#pullrequestreview-861714833
X-GitHub-Login: contrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

It works.

```
 ./results/dnsproxy/bin/dnsproxy -u 1.1.1.1 -p 1053
2022/01/25 10:17:11 [info] Starting dnsproxy 0.40.5
2022/01/25 10:17:11 [info] Starting the DNS proxy server
2022/01/25 10:17:11 [info] Creating the UDP server socket
2022/01/25 10:17:11 [info] Listening to udp://[::]:1053
2022/01/25 10:17:11 [info] Creating a TCP server socket
2022/01/25 10:17:11 [info] Listening to tcp://[::]:1053
2022/01/25 10:17:11 [info] Entering the UDP listener loop on [::]:1053
2022/01/25 10:17:11 [info] Entering the tcp listener loop on [::]:1053
```

Reviewed-by: contrun <contrun@users.noreply.github.com>
