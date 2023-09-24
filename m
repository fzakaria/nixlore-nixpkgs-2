From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tailscale-nginx-auth: init at 1.48.2
Date: Sun, 24 Sep 2023 20:22:59 +0000
Message-ID: <255023.c1732661205@nixpkgs.nixlore.dev>
In-Reply-To: <255023@nixpkgs.nixlore.dev>
References: <255023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255023#issuecomment-1732661205
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Module works for me - meaning i can use e.g.

```
    services.nginx.tailscaleAuth = {
      enable = true;
      virtualHosts = [ "monitor.vpn.example.com" ]
```

And get the appropriate headers like `X-Webauth-Login: phaer`. 
Happy for reviews & feedback regarding the interface, sandboxing or missing configuration options :)
