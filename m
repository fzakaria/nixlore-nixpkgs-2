From: "seqizz" <seqizz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sheldon: init at 0.6.6
Date: Sat, 11 Jun 2022 20:55:55 +0000
Message-ID: <177024.c1152996576@nixpkgs.nixlore.dev>
In-Reply-To: <177024@nixpkgs.nixlore.dev>
References: <177024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177024#issuecomment-1152996576
X-GitHub-Login: seqizz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nope, sadly there is something going on with git version, which fails because of some git-related env variables not set. I tried to set them but couldn't manage it. Supposedly it [shouldn't even happen](https://github.com/rossmacarthur/sheldon/blob/304815b2cf4570b0459219d52a1641489252e9fc/build.rs#L78) on nix build but no idea.
