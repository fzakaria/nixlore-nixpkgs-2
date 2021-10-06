From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update docker-compose to 2.0.1
Date: Wed, 06 Oct 2021 00:26:24 +0000
Message-ID: <140476.c935140761@nixpkgs.nixlore.dev>
In-Reply-To: <140476@nixpkgs.nixlore.dev>
References: <140476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140476#issuecomment-935140761
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The new version will need a complete rewrite as docker-compose is now Go based and works as a Docker plugin.

Maybe the buildx expression can help: https://github.com/NixOS/nixpkgs/blob/nixos-21.05/pkgs/applications/virtualization/docker/buildx.nix#L21

I will try to take a look.
