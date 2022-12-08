From: "contrun" <contrun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clash: 1.11.4 -> 1.12.0
Date: Thu, 08 Dec 2022 06:38:45 +0000
Message-ID: <197353.r1209528805@nixpkgs.nixlore.dev>
In-Reply-To: <197353@nixpkgs.nixlore.dev>
References: <197353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197353#pullrequestreview-1209528805
X-GitHub-Login: contrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

It works.

```
 ./results/clash/bin/clash 
INFO[0000] Start initial compatible provider fallback   
INFO[0000] Start initial compatible provider Proxy      
INFO[0000] Start initial compatible provider fallback-auto 
INFO[0000] Start initial compatible provider preferred-auto 
INFO[0000] Start initial compatible provider auto       
INFO[0000] Start initial compatible provider relay      
INFO[0000] Start initial compatible provider select     
INFO[0000] Start initial compatible provider load-balance 
ERRO[0000] External controller listen error: listen tcp 127.0.0.1:9090: bind: address already in use 
ERRO[0000] Start SOCKS server error: listen tcp :7891: bind: address already in use 
ERRO[0000] Start Redir server error: listen tcp :7892: bind: address already in use 
ERRO[0000] Start TProxy server error: listen tcp :7893: bind: address already in use 
ERRO[0000] Start Mixed(http+socks) server error: listen tcp :7890: bind: address already in use 
WARN[0000] [DNS] redir-host is deprecated, please use fake-ip instead 
INFO[0000] DNS server listening at: [::]:7853          
```

Reviewed-by: contrun <contrun@users.noreply.github.com>
