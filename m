From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nix: add static nix via `pkgs.nixStatic`
Date: Sun, 21 Mar 2021 04:30:59 +0000
Message-ID: <104031.c803510619@nixpkgs.nixlore.dev>
In-Reply-To: <104031@nixpkgs.nixlore.dev>
References: <104031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104031#issuecomment-803510619
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@DavHau The build sadly fails because the default curl now included brotli support which does not static compile.

If you can fix that a we can merge this.
