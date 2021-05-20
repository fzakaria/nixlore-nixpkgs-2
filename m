From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dendrite: remove
Date: Thu, 20 May 2021 08:33:56 +0000
Message-ID: <123753.c844862149@nixpkgs.nixlore.dev>
In-Reply-To: <123753@nixpkgs.nixlore.dev>
References: <123753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123753#issuecomment-844862149
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's sad :(
Did you come across any particular issues when trying systemd credentials?

I think there's no need to remove the package, just the module.

What's @NixOS/nixos-release-managers opinion on this? The rationale is that shipping a broken module is bad because we might have to introduce breaking changes to fix it. That said, the module is working except for `tlsKey` and `tlsCert` options.
