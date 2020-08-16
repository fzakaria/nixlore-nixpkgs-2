From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] nginx: update nginxMainline and nginxModules
Date: Sun, 16 Aug 2020 11:17:16 +0000
Message-ID: <95573.c674513825@nixpkgs.nixlore.dev>
In-Reply-To: <95573@nixpkgs.nixlore.dev>
References: <95573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95573#issuecomment-674513825
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why rename fastcgi-cache-purge to cache-purge?

Original name `ngx_cache_purge` - `https://github.com/nginx-modules/ngx_cache_purge#about`. This module also caches proxy, scgi, uwsgi

> And what do we gain by introducing the name attribute?

Easy to view what modules nginx is built with.
