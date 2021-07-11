From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/peertube: init service
Date: Sun, 11 Jul 2021 11:12:52 +0000
Message-ID: <119110.c877781442@nixpkgs.nixlore.dev>
In-Reply-To: <119110@nixpkgs.nixlore.dev>
References: <119110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119110#issuecomment-877781442
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Package does not evaluate because of import-from-derivation (yarn2nix)... https://gist.github.com/GrahamcOfBorg/fb43e8eead9bf76a69c341ea6416045e

Oh no - I was wondering all the time why the output listing didn't work but locally everything is fine but as far as I know this basically means we have to repackage peertube or find out if we can somehow use yarn without import-from-derivation...
