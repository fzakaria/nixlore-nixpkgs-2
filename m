From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libseccomp: enable static library build
Date: Tue, 01 Sep 2020 10:25:48 +0000
Message-ID: <96556.c684742164@nixpkgs.nixlore.dev>
In-Reply-To: <96556@nixpkgs.nixlore.dev>
References: <96556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96556#issuecomment-684742164
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, was busy at the time. Most of systems will not need static builds so always including them will bloat the closures there.

For that reason, we usually add `false`-by-default `enableStatic` argument that is then enabled in https://github.com/NixOS/nixpkgs/blob/7ebcaec02f2f250220db63ffc87d69663ffdaa86/pkgs/top-level/static.nix
