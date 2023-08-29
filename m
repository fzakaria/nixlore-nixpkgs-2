From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsMusl.ghostscript
Date: Tue, 29 Aug 2023 20:07:32 +0000
Message-ID: <252149.c1698058537@nixpkgs.nixlore.dev>
In-Reply-To: <252149@nixpkgs.nixlore.dev>
References: <252149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/252149#issuecomment-1698058537
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aha it _might_ be possible using preprocessor pragmas called `push_macro` and `pop_macro`, _apparently_ supported by gcc, clang and msvc.
