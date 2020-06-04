From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Disable jit support for rubyMinimal - to reduce closure size significantly
Date: Thu, 04 Jun 2020 10:08:35 +0000
Message-ID: <89445.c638754723@nixpkgs.nixlore.dev>
In-Reply-To: <89445@nixpkgs.nixlore.dev>
References: <89445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89445#issuecomment-638754723
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The suggestion is for `rubyMinimal`, not `ruby`. Isn't `ruby` the derivation that's used to build the gems? According to:

https://github.com/NixOS/nixpkgs/blob/171b556f1c25d8ea55b323a2c709b528114a08d8/pkgs/development/ruby-modules/bundler/default.nix#L1-L3
