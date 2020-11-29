From: "catern" <catern@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] groff: fix PDF manpage building with -Tpdf/gropdf
Date: Sun, 29 Nov 2020 17:48:13 +0000
Message-ID: <101866.c735430600@nixpkgs.nixlore.dev>
In-Reply-To: <101866@nixpkgs.nixlore.dev>
References: <101866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101866#issuecomment-735430600
X-GitHub-Login: catern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That appears to be a complete copy and paste of the package. I was more hoping for a diff. You might try using overrideAttrs instead to change just the "src" attribute: https://nixos.org/manual/nixpkgs/stable/#sec-pkg-overrideAttrs
