From: "lockejan" <lockejan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpunit: enable for all platforms
Date: Tue, 18 Apr 2023 12:58:35 +0000
Message-ID: <226845.c1513081134@nixpkgs.nixlore.dev>
In-Reply-To: <226845@nixpkgs.nixlore.dev>
References: <226845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226845#issuecomment-1513081134
X-GitHub-Login: lockejan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually I'm not sure if this should go into php packages or remain here and just needs the missing flag.
I just noticed that the package is listed in nix packages but not installable on any platform as of now, due to the missing platform attribute.
Maybe someone from @NixOS/php or @onny can chime in here.
