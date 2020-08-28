From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ld doesn't find libevent
Date: Fri, 28 Aug 2020 16:15:09 +0000
Message-ID: <96356.c682815653@nixpkgs.nixlore.dev>
In-Reply-To: <96356@nixpkgs.nixlore.dev>
References: <96356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96356#issuecomment-682815653
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

having a `/lib` would mean impurity, which is someting that nix/nixpkgs/nixos tries to stay clear of, @symphorien suggestion is correct. You should pass the build store paths.
