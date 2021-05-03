From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] mercurial: 5.6 -> 5.8, oxidize
Date: Mon, 03 May 2021 22:26:02 +0000
Message-ID: <121611.c831573932@nixpkgs.nixlore.dev>
In-Reply-To: <121611@nixpkgs.nixlore.dev>
References: <121611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121611#issuecomment-831573932
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`haskellPackages.retrie` is indeed broken - the Rust implementation appears to not quite handle hg status with an hg ignore and --include correctly.
