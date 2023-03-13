From: "ptkato" <ptkato@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-shell -p haskellPackages.ghcup fails
Date: Mon, 13 Mar 2023 11:44:05 +0000
Message-ID: <212716.c1465991698@nixpkgs.nixlore.dev>
In-Reply-To: <212716@nixpkgs.nixlore.dev>
References: <212716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/212716#issuecomment-1465991698
X-GitHub-Login: ptkato
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this an [upstream](https://github.com/haskus/packages/tree/master/haskus-utils-variant) problem? I found no tickets opened in the upstream's issue tracker regarding this particular problem; [relevant lines](https://github.com/haskus/packages/blob/7af3ce7a3742c7ed56e1ea4158a23d80cf58123c/haskus-utils-variant/src/lib/Haskus/Utils/Variant.hs#L662-L681).
