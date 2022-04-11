From: "contrun" <contrun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dnsproxy: 0.42.0 -> 0.42.1
Date: Mon, 11 Apr 2022 07:00:28 +0000
Message-ID: <168235.r937543970@nixpkgs.nixlore.dev>
In-Reply-To: <168235@nixpkgs.nixlore.dev>
References: <168235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168235#pullrequestreview-937543970
X-GitHub-Login: contrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

It worked.

[nix-shell:~/.cache/nixpkgs-review/pr-168235]$ ./results/dnsproxy/bin/dnsproxy -u 1.1.1.1 -p 5678
2022/04/11 14:59:54 [info] Starting dnsproxy 0.42.1
2022/04/11 14:59:54 [info] Starting the DNS proxy server
2022/04/11 14:59:54 [info] Creating the UDP server socket
2022/04/11 14:59:54 [info] Listening to udp://[::]:5678
2022/04/11 14:59:54 [info] Creating a TCP server socket
2022/04/11 14:59:54 [info] Listening to tcp://[::]:5678
2022/04/11 14:59:54 [info] Entering the tcp listener loop on [::]:5678
2022/04/11 14:59:54 [info] Entering the UDP listener loop on [::]:5678

Reviewed-by: contrun <contrun@users.noreply.github.com>
