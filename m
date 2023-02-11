From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix-your-shell: init at 1.0.1
Date: Sat, 11 Feb 2023 19:59:59 +0000
Message-ID: <215733.c1426865215@nixpkgs.nixlore.dev>
In-Reply-To: <215733@nixpkgs.nixlore.dev>
References: <215733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215733#issuecomment-1426865215
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not able to reproduce this, can you show me what your setup is where that happened?

Maybe it is because you had `sha256` and `cargoSha256` set to the same value, nix-update only does plain text replacements and can't handle that
