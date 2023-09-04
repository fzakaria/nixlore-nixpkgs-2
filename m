From: "peterbecich" <peterbecich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Broken package `spago`
Date: Mon, 04 Sep 2023 03:46:55 +0000
Message-ID: <253198.c1704568919@nixpkgs.nixlore.dev>
In-Reply-To: <253198@nixpkgs.nixlore.dev>
References: <253198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253198#issuecomment-1704568919
X-GitHub-Login: peterbecich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should be fixed for FSNotify 4 here: https://github.com/purescript/spago/pull/989

If/when that is merged, I will update https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/development/tools/purescript/spago/spago.nix#L16
