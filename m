From: "endocrimes" <endocrimes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Builds using Go from nixpkgs are not bitwise identical to builds using official Go releases
Date: Fri, 18 Jun 2021 13:58:16 +0000
Message-ID: <125198.c864058816@nixpkgs.nixlore.dev>
In-Reply-To: <125198@nixpkgs.nixlore.dev>
References: <125198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125198#issuecomment-864058816
X-GitHub-Login: endocrimes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately some of the patches that we apply aren't really well documented (https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/compilers/go/1.16.nix), specifically things like the SSL Cert patching - I'll go history diving soon if nobody gets to it before me - hopefully we can move closer to upstream source at least.
