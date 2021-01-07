From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/redshift: use config file instead of passing parameters
Date: Thu, 07 Jan 2021 04:00:18 +0000
Message-ID: <108625.c755868243@nixpkgs.nixlore.dev>
In-Reply-To: <108625@nixpkgs.nixlore.dev>
References: <108625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108625#issuecomment-755868243
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't believe I'm a maintainer for redshift nor do I use redshift locally anymore.

Anyway if you're going to generate a configuration file it might be better to convert it to use a structured attribute set (i.e. `settings`) and generate the file with contents converted from `generators.toINI` (or at least it looks pretty INI-like from your snippet).

If you don't know what I'm talking about, you can probably take a reference from https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/x11/picom.nix#L237.

Nevermind you are using it.
