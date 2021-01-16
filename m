From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nmap: 7.80 -> 7.91
Date: Sat, 16 Jan 2021 18:02:35 +0000
Message-ID: <109555.c761607110@nixpkgs.nixlore.dev>
In-Reply-To: <109555@nixpkgs.nixlore.dev>
References: <109555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109555#issuecomment-761607110
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is an issue with the changed license. https://github.com/NixOS/nixpkgs/pull/105129#issuecomment-734766468

I think a good approach, I would approve and merge, would be to split 7.80 of with the free license and create new, unfree package that has version 7.91. Naming them nmap and nmap-unfree would probably required to remain backwards compatibility.
