From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] certbot: add certbot.withPlugins
Date: Sat, 10 Sep 2022 13:57:58 +0000
Message-ID: <92786.c1242735008@nixpkgs.nixlore.dev>
In-Reply-To: <92786@nixpkgs.nixlore.dev>
References: <92786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92786#issuecomment-1242735008
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can I use this inside my system configuration? Not sure how to configure it
```
environment.systemPackages = with pkgs; [
  (certbot.withPackages (ps: with ps; [ certbot-dns-inwx ] ) )
];
```
