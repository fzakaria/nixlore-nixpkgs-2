From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Deprecate use of stdenv.lib across Nixpkgs
Date: Tue, 05 Oct 2021 02:52:44 +0000
Message-ID: <108938.c934014803@nixpkgs.nixlore.dev>
In-Reply-To: <108938@nixpkgs.nixlore.dev>
References: <108938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108938#issuecomment-934014803
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@samuela With `config.nixpkgs.allowAliases = false;`, you should get a hard error which will allow you to use `--show-trace`. Or you can update Nixpkgs, since it has been removed in https://github.com/NixOS/nixpkgs/commit/d2c9f816e3e8dd1bcb2069276206c19688b62baf.
