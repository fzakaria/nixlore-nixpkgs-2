From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mdns resolution only works on the second try
Date: Wed, 17 Nov 2021 16:31:56 +0000
Message-ID: <146406.c971748920@nixpkgs.nixlore.dev>
In-Reply-To: <146406@nixpkgs.nixlore.dev>
References: <146406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146406#issuecomment-971748920
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

uggggggh ok, now that I have taken a closer look at the tcpdump output... The very first request that happens is a PTR request to the upstream dns server(?) with the ip address of the ap(???). So, it knows the address already?
