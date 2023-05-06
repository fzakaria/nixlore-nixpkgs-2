From: "cbr9" <cbr9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 1Password: op-ssh-sign nowhere in PATH
Date: Sat, 06 May 2023 15:26:50 +0000
Message-ID: <230357.c1537164900@nixpkgs.nixlore.dev>
In-Reply-To: <230357@nixpkgs.nixlore.dev>
References: <230357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230357#issuecomment-1537164900
X-GitHub-Login: cbr9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nevermind, I am new to nix. I realized I could just link it as "{pkgs._1password-gui}/share/1password/op-ssh-sign"...
However, I did notice that it was downloaded again, probably because I installed it from my configuration.nix with "programs._1password-gui", but this is installing it directly from nixpkgs.

If there is a better way to do, I'd really appreciate some guidance :)
