From: "contrun" <contrun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clash: 1.6.0 -> 1.10.0
Date: Tue, 22 Mar 2022 07:36:18 +0000
Message-ID: <164004.r916771280@nixpkgs.nixlore.dev>
In-Reply-To: <164004@nixpkgs.nixlore.dev>
References: <164004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164004#pullrequestreview-916771280
X-GitHub-Login: contrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

It worked. Thanks.

```
./results/clash/bin/clash 
INFO[0000] Start initial compatible provider load-balance 
INFO[0000] Start initial compatible provider select     
INFO[0000] Start initial compatible provider relay      
INFO[0000] Start initial compatible provider fallback-auto 
INFO[0000] Start initial compatible provider preferred-auto 
INFO[0000] Start initial compatible provider auto       
INFO[0000] Start initial compatible provider fallback   
INFO[0000] Start initial compatible provider Proxy      
INFO[0000] RESTful API listening at: 127.0.0.1:9090     
INFO[0000] SOCKS proxy listening at: [::]:7891          
WARN[0000] Failed to start Redir UDP Listener: operation not permitted 
INFO[0000] Redirect proxy listening at: [::]:7892       
ERRO[0000] Start Redir server error: operation not permitted 
ERRO[0000] Start TProxy server error: operation not permitted 
INFO[0000] Mixed(http+socks) proxy listening at: [::]:7890 
INFO[0000] DNS server listening at: [::]:7853           
```

Reviewed-by: contrun <contrun@users.noreply.github.com>
