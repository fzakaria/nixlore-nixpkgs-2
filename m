From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Caddy: import Error during parsing: File to import not found
Date: Thu, 18 Feb 2021 13:24:39 +0000
Message-ID: <113534.c781341118@nixpkgs.nixlore.dev>
In-Reply-To: <113534@nixpkgs.nixlore.dev>
References: <113534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113534#issuecomment-781341118
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for posting. The context helps.

I think this is what you want:
```
services.caddy.config = builtins.readFile "/var/www/davidak/web/Caddyfile";
```
