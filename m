From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tor-insecure: new service, based on tor
Date: Sat, 30 Oct 2021 18:20:58 +0000
Message-ID: <143875.c955573034@nixpkgs.nixlore.dev>
In-Reply-To: <143875@nixpkgs.nixlore.dev>
References: <143875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143875#issuecomment-955573034
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

todo: force separation of the "secure" tor service and tor-insecure

tor service forced config

```
HiddenServiceSingleHopMode = false;
HiddenServiceNonAnonymousMode = false;
```


tor-insecure service forced config

```
HiddenServiceSingleHopMode = true;
HiddenServiceNonAnonymousMode = true;
SocksPort = 0;
```
