From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox: about:crashes don't work
Date: Tue, 29 Dec 2020 17:10:26 +0000
Message-ID: <107889.c752165614@nixpkgs.nixlore.dev>
In-Reply-To: <107889@nixpkgs.nixlore.dev>
References: <107889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107889#issuecomment-752165614
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Firefox is compiled without crash reporting support by default: https://github.com/NixOS/nixpkgs/blob/85c8f75393d7b0e593b3accd3b52155f63daa4f1/pkgs/applications/networking/browsers/firefox/common.nix#L43 I don't know why, though.
