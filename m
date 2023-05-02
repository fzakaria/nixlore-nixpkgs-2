From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: neovim-nightly (darwin)
Date: Tue, 02 May 2023 15:15:46 +0000
Message-ID: <229275.c1531658871@nixpkgs.nixlore.dev>
In-Reply-To: <229275@nixpkgs.nixlore.dev>
References: <229275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229275#issuecomment-1531658871
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I could look into creating a patch later (it doesn't exist as of now).
It should be enough to build lpeg as a .dylib and to pass that to neovim's `buildInputs` when building for darwin.
