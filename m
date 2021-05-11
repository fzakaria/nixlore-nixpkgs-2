From: "dlesl" <dlesl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rebar3-nix: init at 0.1.0
Date: Tue, 11 May 2021 20:57:49 +0000
Message-ID: <122632.c839161896@nixpkgs.nixlore.dev>
In-Reply-To: <122632@nixpkgs.nixlore.dev>
References: <122632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122632#issuecomment-839161896
X-GitHub-Login: dlesl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

More context at #119452. This is a rebar3 plugin that can generate nix expressions for `rebar3` projects. It is also intended to replace the [rebar3 bootstrap script](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/tools/build-managers/rebar3/rebar3-nix-bootstrap) (but before making that change there's an alternative approach I'd like to investigate in #122633).

Before merging we should tag `rebar3_nix` and give it a version number, @gleber would 0.1.0 be OK with you?

As an example of how it can be used I've included an `updateScript` for rebar3.
