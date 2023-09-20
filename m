From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] runInMkShell: init
Date: Wed, 20 Sep 2023 18:45:22 +0000
Message-ID: <256153.c1728257942@nixpkgs.nixlore.dev>
In-Reply-To: <256153@nixpkgs.nixlore.dev>
References: <256153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256153#issuecomment-1728257942
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Needs tests

Where should I put them?

> Nice addition, if I understand correctly, this is an abstraction of https://github.com/NixOS/nixpkgs/blob/master/pkgs/shells/fish/wrapper.nix but for any shell? Right?

IDK exactly. The idea here is to generate a wrapper script that runs the passed command inside a nix-shell like environment.
