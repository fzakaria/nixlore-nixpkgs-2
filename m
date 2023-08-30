From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulseaudio: expose config.h used in the build
Date: Wed, 30 Aug 2023 12:29:24 +0000
Message-ID: <252235.c1699078294@nixpkgs.nixlore.dev>
In-Reply-To: <252235@nixpkgs.nixlore.dev>
References: <252235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252235#issuecomment-1699078294
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> https://github.com/neutrinolabs/pulseaudio-module-xrdp/wiki/README#debian-9--ubuntu
> 
> Says the pulseaudio source must be configured so can't just copy it from`.src`

And it needs to be configured because of the config.h it generates. With this patch pulseaudio-module-xrdp at least appears in pactl list. Can't say the same to pipewire-pulse tho.
