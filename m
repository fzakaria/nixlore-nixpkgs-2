From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xmlsort: init at 1.01
Date: Mon, 05 Oct 2020 07:58:15 +0000
Message-ID: <99606.c703468525@nixpkgs.nixlore.dev>
In-Reply-To: <99606@nixpkgs.nixlore.dev>
References: <99606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99606#issuecomment-703468525
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [..] shortening step on Darwin automatically for everything in $out/bin ?

That's a good idea, was thinking to also check if including `perlPreHook = stdenv.lib.optionalString stdenv.isDarwin "export LD=$CC";` would also work.
