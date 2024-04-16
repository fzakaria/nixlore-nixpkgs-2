From: "Iv4nS" <Iv4nS@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: netclient: No support for DNS due to requiring modification of /etc/hosts
Date: Tue, 16 Apr 2024 15:01:38 +0000
Message-ID: <260817.c2059309622@nixpkgs.nixlore.dev>
In-Reply-To: <260817@nixpkgs.nixlore.dev>
References: <260817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260817#issuecomment-2059309622
X-GitHub-Login: Iv4nS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> FYI: solved DNS completely server-side without any client-side config (wired up CoreDNS as `NS` record) [#283768 (comment)](https://github.com/NixOS/nixpkgs/pull/283768#issuecomment-1912175838)

Hello there, would you be able to expand how or what did you do specifically?

I did 1, 2 and 3 from this: https://docs.netmaker.io/architecture.html#coredns

but where did you wire the NS record? an actual domain pointing (which one?) to the netmaker server public address or how?
