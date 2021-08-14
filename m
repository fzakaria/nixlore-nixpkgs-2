From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/formats: fix #133802
Date: Sat, 14 Aug 2021 14:28:18 +0000
Message-ID: <133807.r730098498@nixpkgs.nixlore.dev>
In-Reply-To: <133807@nixpkgs.nixlore.dev>
References: <133807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133807#pullrequestreview-730098498
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM!

https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/services/web-servers/trafficserver.nix#L277
```
# services.trafficserver.enable = true;
cat /etc/trafficserver/ip_allow.yaml
cat /etc/trafficserver/logging.yaml
cat /etc/trafficserver/sni.yaml
cat /etc/trafficserver/strategies.yaml
sudo systemctl status trafficserver.service 
```

Reviewed-by: mohe2015 <mohe2015@users.noreply.github.com>
