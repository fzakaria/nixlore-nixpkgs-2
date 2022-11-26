From: "voidzero" <voidzero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hosts: force adding hostname to ::1 causes issues with dnsmasq
Date: Sat, 26 Nov 2022 14:56:51 +0000
Message-ID: <202097.c1328060508@nixpkgs.nixlore.dev>
In-Reply-To: <202097@nixpkgs.nixlore.dev>
References: <202097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/202097#issuecomment-1328060508
X-GitHub-Login: voidzero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's doing this because of the fact that I'm using it a DNS server which uses /etc/hosts to answer to DNS requests. Not a bug, a feature : )
