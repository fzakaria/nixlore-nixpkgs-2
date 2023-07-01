From: "dit7ya" <dit7ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gtklock package does not set up PAM config, making it impossible to unlock the screen
Date: Sat, 01 Jul 2023 10:09:27 +0000
Message-ID: <240886.c1615827127@nixpkgs.nixlore.dev>
In-Reply-To: <240886@nixpkgs.nixlore.dev>
References: <240886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/240886#issuecomment-1615827127
X-GitHub-Login: dit7ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The workaround is mentioned in the package's longDescription field - https://github.com/NixOS/nixpkgs/blob/b72aa95f7f096382bff3aea5f8fde645bca07422/pkgs/tools/wayland/gtklock/default.nix#L50

I am not sure what would be a better solution?
