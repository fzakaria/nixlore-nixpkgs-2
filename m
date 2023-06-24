From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sddm: 0.19.0 -> 0.20.0
Date: Sat, 24 Jun 2023 10:38:42 +0000
Message-ID: <239389.c1605379505@nixpkgs.nixlore.dev>
In-Reply-To: <239389@nixpkgs.nixlore.dev>
References: <239389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239389#issuecomment-1605379505
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also I think we can ignore maliit for now by not passing `--inputmethod` to kwin, though we'll probably want it eventually for touch users.

Adding kirigami2 to kwin's `buildInputs` works. Note that it's already a transitive dependency through plasma-framework (that's why Arch works out-of-box). Can we just also propagate it?
