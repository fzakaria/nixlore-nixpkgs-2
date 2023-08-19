From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pdf-sign install failure
Date: Sat, 19 Aug 2023 12:38:36 +0000
Message-ID: <250046.c1684935148@nixpkgs.nixlore.dev>
In-Reply-To: <250046@nixpkgs.nixlore.dev>
References: <250046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250046#issuecomment-1684935148
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, just a tip, if you're using flakes, you can run `nix shell .#pdf-sign` from the repo, which allows you to use the actual `nixpkgs` state. It also has autocompletion on the package names.
(Although this means that running `nix-info` will just give back you channel's info and not the used `nixpkgs` revisions info)
