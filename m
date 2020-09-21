From: "ericdallo" <ericdallo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Should dart and cache be made available when installing Flutter?
Date: Mon, 21 Sep 2020 22:55:44 +0000
Message-ID: <98405.c696421932@nixpkgs.nixlore.dev>
In-Reply-To: <98405@nixpkgs.nixlore.dev>
References: <98405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98405#issuecomment-696421932
X-GitHub-Login: ericdallo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks :)
 `lsp-dart` already have these variables to customize, you can `(setq lsp-dart-sdk-dir "your-dart-sdk")` and `(setq lsp-dart-flutter-sdk-dir "flutter-sdk-dir")`, but I think the issue here is that the nix flutter derivation, does not include the dart sdk under `bin/cache/dart-sdk`, I'll try to open a PR adding the dart-derivation under this path for the flutter derivation, this should solve most problems, what do you think?
