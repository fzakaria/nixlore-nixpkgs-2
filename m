From: "Lord-Valen" <Lord-Valen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/regreet: greeter spans multiple monitors
Date: Mon, 17 Apr 2023 18:48:19 +0000
Message-ID: <226586.c1511907069@nixpkgs.nixlore.dev>
In-Reply-To: <226586@nixpkgs.nixlore.dev>
References: <226586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226586#issuecomment-1511907069
X-GitHub-Login: Lord-Valen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we want to stick with just cage in the module, it's probably best to see if we can get `-m last` working for now. Or wait for https://github.com/cage-kiosk/cage/issues/247 implementation, though cage's development velocity has slowed down significantly.

Alternatively, we could add a compositor option to the module, giving the option to switch between cage and a minimal sway configuration (and possibly others in the future).
