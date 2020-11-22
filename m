From: "Moredread" <Moredread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] nixos/caddy: remove services.caddy.agree
Date: Sun, 22 Nov 2020 01:01:31 +0000
Message-ID: <102186.c731660390@nixpkgs.nixlore.dev>
In-Reply-To: <102186@nixpkgs.nixlore.dev>
References: <102186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102186#issuecomment-731660390
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/caddyserver/caddy/blob/master/.github/SECURITY.md#supported-versions lists caddy v1 as unsupported for security fixes. Not sure what we should do, but as there don't seem to be reports yet of this issue by other people it might be a good idea to deprecate caddy v1 in the module for 20.09
