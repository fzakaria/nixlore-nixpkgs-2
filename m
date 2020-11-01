From: "lschuermann" <lschuermann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stunnel service: allow specifying listening ip
Date: Sun, 01 Nov 2020 17:10:51 +0000
Message-ID: <99003.c720120616@nixpkgs.nixlore.dev>
In-Reply-To: <99003@nixpkgs.nixlore.dev>
References: <99003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99003#issuecomment-720120616
X-GitHub-Login: lschuermann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the contribution, sorry for the delay! The change looks fine to me, works and is in line with the documentation:
```
accept = [HOST:]PORT
   accept connections on specified address
   If no host specified, defaults to all IPv4 addresses for the local host.
   To listen on all IPv6 addresses use:
       accept = :::PORT
```

Maybe we want to also document this behavior? It's quite unconventional to not put IPv6 addresses in square brackets (which will break). Otherwise, this looks fine.
