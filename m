From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2022-04-15
Date: Sat, 16 Apr 2022 00:44:38 +0000
Message-ID: <168737.c1100487477@nixpkgs.nixlore.dev>
In-Reply-To: <168737@nixpkgs.nixlore.dev>
References: <168737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168737#issuecomment-1100487477
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the stdenv is not being passed through here https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/qt-5/5.15/default.nix#L121-L130= and callPackage uses the default top-level stdenv. If we pass it there ot every package I think it could work.
