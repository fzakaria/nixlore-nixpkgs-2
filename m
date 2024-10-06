From: "ofalvai" <ofalvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Helix additional language config fails because it cannot write to nix store
Date: Sun, 06 Oct 2024 09:07:09 +0000
Message-ID: <217860.c2395358947@nixpkgs.nixlore.dev>
In-Reply-To: <217860@nixpkgs.nixlore.dev>
References: <217860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217860#issuecomment-2395358947
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also think this can be closed. The latest docs say that `~/.config/helix/runtime` has a higher priority than `$HELIX_DEFAULT_RUNTIME` (which the derivation sets correctly)

https://docs.helix-editor.com/building-from-source.html#multiple-runtime-directories
