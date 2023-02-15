From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Caddy: Caddyfile input is not formatted
Date: Wed, 15 Feb 2023 22:22:15 +0000
Message-ID: <216149.c1432136760@nixpkgs.nixlore.dev>
In-Reply-To: <216149@nixpkgs.nixlore.dev>
References: <216149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216149#issuecomment-1432136760
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@halictuz that is a different issue.
Similar, yes, but the context differs.
OP ran into an error of the nixos module (which is used by the package tests).

You on the other hand, are encountering a runtime warning, not an error.
Please refer to the official cli documentation at https://caddyserver.com/docs/command-line#caddy-fmt

You want to use `caddy fmt --overwrite`

Your issue is not specific to v2.6.3
