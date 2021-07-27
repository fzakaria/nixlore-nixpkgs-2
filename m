From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lisp-packages.nix: update Nyxt
Date: Tue, 27 Jul 2021 12:58:22 +0000
Message-ID: <131665.c887489904@nixpkgs.nixlore.dev>
In-Reply-To: <131665@nixpkgs.nixlore.dev>
References: <131665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131665#issuecomment-887489904
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not exactly eager to edit generated files, and putting the real version into overrides sounds «update-forgetting-prone»… So I guess globally the way to go is to add cl-webkit2-nyxt in lispPackages that overrides the Quicklisp-converted version.
