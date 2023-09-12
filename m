From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quicktype: use buildNpmPackage
Date: Tue, 12 Sep 2023 14:44:34 +0000
Message-ID: <254443.rc1323156783@nixpkgs.nixlore.dev>
In-Reply-To: <254443.rc1322829660@nixpkgs.nixlore.dev>
References: <254443@nixpkgs.nixlore.dev> <254443.rc1322829660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254443#discussion_r1323156783
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qu/quicktype/package.nix b/pkgs/by-name/qu/quicktype/package.nix

`nodePackages` was never really used for libraries because we don't package JS libraries like we do Python ones. See https://github.com/NixOS/nixpkgs/issues/229475.
