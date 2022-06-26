From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-providers.equinix: init at 1.5.0
Date: Sun, 26 Jun 2022 11:39:07 +0000
Message-ID: <177947.c1166504439@nixpkgs.nixlore.dev>
In-Reply-To: <177947@nixpkgs.nixlore.dev>
References: <177947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177947#issuecomment-1166504439
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm thinking of something similar to ruby where there is a callback applied during the construction phase.

See https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/ruby-modules/gem-config/default.nix . The rubygem constructor looks at that map and applies patches during the build.
