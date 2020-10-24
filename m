From: "quyse" <quyse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ctags: fix sha256
Date: Sat, 24 Oct 2020 20:56:19 +0000
Message-ID: <101590.c716054014@nixpkgs.nixlore.dev>
In-Reply-To: <101590@nixpkgs.nixlore.dev>
References: <101590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101590#issuecomment-716054014
X-GitHub-Login: quyse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks to me `nix-prefetch-svn` should use UTC as well, to calculate the same hash as `fetchsvn` during normal Nix build. I will file another issue about it.
