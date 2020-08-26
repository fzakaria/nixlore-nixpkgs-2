From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nginx: can't change cache and log directories
Date: Wed, 26 Aug 2020 18:53:43 +0000
Message-ID: <96191.c681061085@nixpkgs.nixlore.dev>
In-Reply-To: <96191@nixpkgs.nixlore.dev>
References: <96191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96191#issuecomment-681061085
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Izorkin Would it be feasible to not hard-code those directories at all and just set them in the nixos module by default? Is there anything we would loose here? I think some configuration option can be passed via command line? The only issue I potentially see is that syntax errors in the configuration don't get logged properly to `/var/log/nginx`.
