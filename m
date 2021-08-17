From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wordpress: caddy support
Date: Tue, 17 Aug 2021 09:44:39 +0000
Message-ID: <132663.c900151032@nixpkgs.nixlore.dev>
In-Reply-To: <132663@nixpkgs.nixlore.dev>
References: <132663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132663#issuecomment-900151032
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One small thing, I'm trying to add the ability for caddy to merge multiple configs.
The idea being that if you enable caddy, it wouldn't override your config and you could just merge everything.
You might be interested by the PR https://github.com/NixOS/nixpkgs/pull/134384
It might affect slightly your PR.
