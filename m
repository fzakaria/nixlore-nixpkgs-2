From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] transmission: apply RFC0042 and harden the service
Date: Fri, 24 Jul 2020 07:16:54 +0000
Message-ID: <92106.c663381761@nixpkgs.nixlore.dev>
In-Reply-To: <92106@nixpkgs.nixlore.dev>
References: <92106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92106#issuecomment-663381761
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Tested this on top of 20.03. Everything seems to work fine. the default listen-port of the rpc changed so I had to add `rpc-bind-address = "0.0.0.0";` to my transmisson settings. This change of default behavior should probably be mentioned in the release-notes.
> 
> Hmm, `services.transmission.port` default was `9091` and so the new `services.transmission.settings.rpc-port` has the same default, what I can see that has changed is that now `services.transmission.port` can no longer have a default, and thus must be defined if used (eg. in a firewall). But I don't understand why changing `rpc-bind-address` would fix something related to the listening port.

whoopsie, I meant the default listen address. I couldn't connect from my other devices to my transmission instance.
