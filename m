From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP filament: init at 1.15.0
Date: Thu, 09 Dec 2021 14:57:45 +0000
Message-ID: <149648.c989929624@nixpkgs.nixlore.dev>
In-Reply-To: <149648@nixpkgs.nixlore.dev>
References: <149648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149648#issuecomment-989929624
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aliases are not allowed here, I guess you can try just use `llvmPackages_11.stdenv`?

https://github.com/NixOS/nixpkgs/blob/61727e0e57e73113aca16981ea00275b299fbf94/pkgs/top-level/aliases.nix#L129
