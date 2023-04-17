From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/regreet: greeter spans multiple monitors
Date: Mon, 17 Apr 2023 10:42:36 +0000
Message-ID: <226586.c1511108854@nixpkgs.nixlore.dev>
In-Reply-To: <226586@nixpkgs.nixlore.dev>
References: <226586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226586#issuecomment-1511108854
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure what the best course of action is here. We could set sway as the default runner for the greeter, but it's a bit of a stretch to enable it by default in my opinion. I use it and it works fine, but I'm not sure whether users would want sway to be the default. Configuring it is also more involved.

If you wish to use sway to get around this problem, you can take a look at [my configuration](https://github.com/fufexan/dotfiles/blob/3424cbacd92d03df9367a5a3b76416ee341ebb1b/modules/greetd.nix).
