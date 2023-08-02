From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: References to `pkgs` from `~/.config/nixpkgs/config.nix` produce infinite recursion
Date: Wed, 02 Aug 2023 03:01:03 +0000
Message-ID: <246676.c1661416742@nixpkgs.nixlore.dev>
In-Reply-To: <246676@nixpkgs.nixlore.dev>
References: <246676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/246676#issuecomment-1661416742
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`git bisect` points to d7aad245314ef6b026707bf41c36461d450ef3ab, which is the logic the Darwin stdenv rework copied. 😫
