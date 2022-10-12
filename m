From: "contrun" <contrun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dnsproxy: 0.45.2 -> 0.45.3
Date: Wed, 12 Oct 2022 01:44:10 +0000
Message-ID: <195560.r1138328459@nixpkgs.nixlore.dev>
In-Reply-To: <195560@nixpkgs.nixlore.dev>
References: <195560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195560#pullrequestreview-1138328459
X-GitHub-Login: contrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

It works.
[nix-shell:~/.cache/nixpkgs-review/pr-195560]$ ./results/dnsproxy/bin/dnsproxy -u 8.8.8.8 -p5533
2022/10/12 09:43:41 [info] Starting dnsproxy 0.45.3
2022/10/12 09:43:41 [info] Starting the DNS proxy server
2022/10/12 09:43:41 [info] Creating the UDP server socket
2022/10/12 09:43:41 [info] Listening to udp://[::]:5533
2022/10/12 09:43:41 [info] Creating a TCP server socket
2022/10/12 09:43:41 [info] Listening to tcp://[::]:5533
2022/10/12 09:43:41 [info] Entering the tcp listener loop on [::]:5533
2022/10/12 09:43:41 [info] Entering the UDP listener loop on [::]:5533

Reviewed-by: contrun <contrun@users.noreply.github.com>
