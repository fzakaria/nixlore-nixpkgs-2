From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: add more compressMimeTypes
Date: Mon, 16 Oct 2023 10:28:02 +0000
Message-ID: <245500.c1764176739@nixpkgs.nixlore.dev>
In-Reply-To: <245500@nixpkgs.nixlore.dev>
References: <245500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245500#issuecomment-1764176739
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In latest mime-types changed to:
- `application/javascript` and `application/x-javascript` -> `text/javascript  es js mjs;`
- `application/rss+xml` -> `application/x-rss+xml  rss;`
- `font/eot` -> `application/vnd.ms-fontobject  eot;`

These mime-types are not prescribed in `${pkgs.mailcap}/etc/nginx/mime.types` and `${pkgs.media-types}/etc/nginx/mime.typesёЖ
- `image/x-icon`
- `text/x-cross-domain-policy`
so they won't work.
