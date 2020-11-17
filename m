From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nix: add static nix via `pkgs.nixStatic`
Date: Tue, 17 Nov 2020 18:51:04 +0000
Message-ID: <104031.c729130056@nixpkgs.nixlore.dev>
In-Reply-To: <104031@nixpkgs.nixlore.dev>
References: <104031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104031#issuecomment-729130056
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd like to have it built by hydra due to caching and also to increase the reliability. If it's not built by hydra, nobody will notice if it breaks.
