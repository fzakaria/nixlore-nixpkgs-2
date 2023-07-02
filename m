From: "steinerkelvin" <steinerkelvin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: discord: krisp module doesn't load
Date: Sun, 02 Jul 2023 15:14:02 +0000
Message-ID: <195512.c1616698347@nixpkgs.nixlore.dev>
In-Reply-To: <195512@nixpkgs.nixlore.dev>
References: <195512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195512#issuecomment-1616698347
X-GitHub-Login: steinerkelvin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've packaged @S-NA 's solution on `github:steinerkelvin/dotfiles#discord-krisp-patch`

One can just run:
```sh
nix run "github:steinerkelvin/dotfiles#discord-krisp-patch"
```
and Discord will be patched.

(it's not a package for Discord, just to run the patching script)
