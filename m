From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crate2nix: init at 0.8.0
Date: Thu, 25 Mar 2021 07:24:01 +0000
Message-ID: <104027.c806425541@nixpkgs.nixlore.dev>
In-Reply-To: <104027@nixpkgs.nixlore.dev>
References: <104027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104027#issuecomment-806425541
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Wouldn't it make sense to include [tools.nix](https://github.com/kolloch/crate2nix/blob/master/tools.nix) as well to generate the build file on the fly?

@shimunn You should be able to use `${crate2nix.src}/tools.nix` in a string context.
