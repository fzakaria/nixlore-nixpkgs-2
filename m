From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nginx: add proxyCache options
Date: Tue, 29 Nov 2022 17:03:57 +0000
Message-ID: <198314.c1330976620@nixpkgs.nixlore.dev>
In-Reply-To: <198314@nixpkgs.nixlore.dev>
References: <198314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198314#issuecomment-1330976620
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmm, NixOS containers do not have a systemd PID1 or something? How can the service even start? It depends so much on systemd.
> 
> I do think that `/tmp` is not the question but why are we not using `RuntimeDirectory` and putting the cache into `/run/nginx/`?

Systemd service is not used to run nginx. Moving to `/run/nginx/` folder will not fix error.
