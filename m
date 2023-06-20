From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nftables: extend check redirects
Date: Tue, 20 Jun 2023 23:44:29 +0000
Message-ID: <238846.c1599741342@nixpkgs.nixlore.dev>
In-Reply-To: <238846@nixpkgs.nixlore.dev>
References: <238846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238846#issuecomment-1599741342
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Btw, if you want to do this now, here's a hack to work around the limitation:
```
export(){
  command export "$1:/etc/hosts=${config.environment.etc.hosts.source}"
}
```
