From: "mayl" <mayl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cppcheck-htmlreport doesn't work
Date: Sat, 30 Jan 2021 12:26:34 +0000
Message-ID: <111303.c770204567@nixpkgs.nixlore.dev>
In-Reply-To: <111303@nixpkgs.nixlore.dev>
References: <111303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111303#issuecomment-770204567
X-GitHub-Login: mayl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Shebang at the top of `cppcheck-htmlreport` has a path to a python interperter in the `nix-store`, but looking at the `nix-expression` I don't know how it gets there.  Can someone explain how it gets in there?
