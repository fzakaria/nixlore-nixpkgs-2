From: "fidgetingbits" <fidgetingbits@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to export drawio diagram using the CLI
Date: Fri, 29 Aug 2025 07:13:31 +0000
Message-ID: <250986.c3235988147@nixpkgs.nixlore.dev>
In-Reply-To: <250986@nixpkgs.nixlore.dev>
References: <250986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250986#issuecomment-3235988147
X-GitHub-Login: fidgetingbits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just ran into this running a script I use to drive drawio headless and although I can live with `env -u WAYLAND_DISPLAY` for now, I wonder if the `drawio-headless` package should explicitly unset this variable for now? Since it's meant to be run headless there shouldn't be any negative effect if `WAYLAND_DISPLAY` is unset right? At least until someone can figure out what the actual underlying problem is and fix it properly?
