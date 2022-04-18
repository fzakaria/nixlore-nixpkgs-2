From: "izik1" <izik1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: git 2.35.2 breaks nixos-rebuild with flake repo owned by non-root user
Date: Mon, 18 Apr 2022 18:07:58 +0000
Message-ID: <169193.c1101617806@nixpkgs.nixlore.dev>
In-Reply-To: <169193@nixpkgs.nixlore.dev>
References: <169193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169193#issuecomment-1101617806
X-GitHub-Login: izik1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note: An extra hacky work around if you can't modify root's gitconfig (say, because you'd need to use this same flake to do so) is to `chown` the directory to root, do your temp fix, and chown it back :rofl: (I wouldn't recommend doing that unless you have to _and_ know what you're doing)
