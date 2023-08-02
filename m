From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: References to `pkgs` from `~/.config/nixpkgs/config.nix` produce infinite recursion
Date: Wed, 02 Aug 2023 19:43:37 +0000
Message-ID: <246676.c1662873659@nixpkgs.nixlore.dev>
In-Reply-To: <246676@nixpkgs.nixlore.dev>
References: <246676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/246676#issuecomment-1662873659
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm curious if anyone actually has any use for referencing anything other than `lib` from `pkgs` in the config file. In theory we could just hand the config file `{ pkgs = { inherit lib; }; }` and call it a day. Though I'm guessing there's at least one person out there who's actually accessing other things from pkgs for whatever reason (I suppose there's a potential use of e.g. `permittedInsecurePackages = [ pkgs.someInsecurePackage.name ]`).
