From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/console: move enable option out of let in
Date: Thu, 27 Oct 2022 22:45:24 +0000
Message-ID: <197867.c1294204444@nixpkgs.nixlore.dev>
In-Reply-To: <197867@nixpkgs.nixlore.dev>
References: <197867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197867#issuecomment-1294204444
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Tried out false, does not disable the getty target/services.

It's not mean to: this module solely takes care of configuring the console (keymap, font, colors, ...), not providing one.
That's why I say the "enable virtual console" description is misleading.
