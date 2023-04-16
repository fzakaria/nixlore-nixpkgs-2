From: "kylechui" <kylechui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `keyd` only remaps laptop keyboard
Date: Sun, 16 Apr 2023 20:52:02 +0000
Message-ID: <226346.c1510485030@nixpkgs.nixlore.dev>
In-Reply-To: <226346@nixpkgs.nixlore.dev>
References: <226346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226346#issuecomment-1510485030
X-GitHub-Login: kylechui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tangentially related, but `keyd` also has an [issue with laptop keyboards](https://github.com/rvaiya/keyd/issues/66) where `libinput`'s `DisableWhileTyping` feature doesn't work on laptops while `keyd` is running. It has something to do with the fact that `keyd` generates a virtual keyboard/pointer (which makes it harder to match touchpad/keyboard), and is solved using device quirks, but I'm not experienced enough to figure out how to "make it work". If possible, some way to build this into the service would be much appreciated and would help alleviate this "gotcha" :)

Edit: I tried restarting the service and it works great now!
