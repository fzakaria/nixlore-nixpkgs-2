From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome3.mutter: 3.36.4 -> 3.36.5
Date: Thu, 20 Aug 2020 21:06:22 +0000
Message-ID: <95474.c677904760@nixpkgs.nixlore.dev>
In-Reply-To: <95474@nixpkgs.nixlore.dev>
References: <95474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95474#issuecomment-677904760
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The failure on hydra indicates that the dbus session might not be up yet? We probably need a better way to wait for gnome-shell to be properly set up.

Yep, that is entirely the problem. The only thing better would be to actually extend the testing driver.
