From: "contrun" <contrun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dnsproxy: 0.41.4 -> 0.42.0
Date: Tue, 22 Mar 2022 06:53:37 +0000
Message-ID: <165205.r916732343@nixpkgs.nixlore.dev>
In-Reply-To: <165205@nixpkgs.nixlore.dev>
References: <165205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165205#pullrequestreview-916732343
X-GitHub-Login: contrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

It works.

./results/dnsproxy/bin/dnsproxy -u 1.1.1.1 -p 5678
2022/03/22 14:51:09 [info] Starting dnsproxy 0.42.0
2022/03/22 14:51:09 [info] Starting the DNS proxy server
2022/03/22 14:51:09 [info] Creating the UDP server socket
2022/03/22 14:51:09 [info] Listening to udp://[::]:5678
2022/03/22 14:51:09 [info] Creating a TCP server socket
2022/03/22 14:51:09 [info] Listening to tcp://[::]:5678
2022/03/22 14:51:09 [info] Entering the UDP listener loop on [::]:5678
2022/03/22 14:51:09 [info] Entering the tcp listener loop on [::]:5678

Reviewed-by: contrun <contrun@users.noreply.github.com>
