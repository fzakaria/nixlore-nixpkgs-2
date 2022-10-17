From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Tweak nginx config for Let's Encrypt ACME challenges
Date: Mon, 17 Oct 2022 16:58:56 +0000
Message-ID: <195745.c1281173588@nixpkgs.nixlore.dev>
In-Reply-To: <195745@nixpkgs.nixlore.dev>
References: <195745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195745#issuecomment-1281173588
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the "~^" use case is wrong - http://hg.nginx.org/nginx/file/stable-1.22/src/http/ngx_http_core_module.c#l3008
Sorry for confusing.
