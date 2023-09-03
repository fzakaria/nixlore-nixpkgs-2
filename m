From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] starship: expose presets in share/starship/presets
Date: Sun, 03 Sep 2023 21:04:48 +0000
Message-ID: <253105.c1704401756@nixpkgs.nixlore.dev>
In-Reply-To: <253105@nixpkgs.nixlore.dev>
References: <253105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253105#issuecomment-1704401756
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, you dont need to expose those files just to import them. You can use `starship.src` for that. See https://github.com/nagy/dotfiles/blob/master/modules/starship.nix#L11 as an example.
