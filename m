From: "richousrick" <richousrick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Invalid nftables configuration flushes rulesets.
Date: Fri, 30 Dec 2022 23:10:01 +0000
Message-ID: <207058.c1368118958@nixpkgs.nixlore.dev>
In-Reply-To: <207058@nixpkgs.nixlore.dev>
References: <207058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207058#issuecomment-1368118958
X-GitHub-Login: richousrick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the late response.

@ajs124 
>  your usecase where you have the file separately would probably be fixed by doing networking.nftables.rulesetFile = ./netfilter; instead of networking.nftables.rulesetFile = toString ./netfilter;.

This solved that issue; really sorry, for some reason I thought that it was expecting a string.

@duament I meant restart the system.
