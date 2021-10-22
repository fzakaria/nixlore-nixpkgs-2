From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Monica
Date: Fri, 22 Oct 2021 00:40:56 +0000
Message-ID: <106354.c949116703@nixpkgs.nixlore.dev>
In-Reply-To: <106354@nixpkgs.nixlore.dev>
References: <106354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106354#issuecomment-949116703
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This evokes me a question:
> 
> How to package those webapps?

Take a look at:

- https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/servers/web-apps/wallabag/default.nix#L28
- https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/servers/nextcloud/default.nix

I think the magic is modules and its relation to a web server.
