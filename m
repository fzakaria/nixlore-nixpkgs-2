From: "Svenum" <Svenum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hardware.logitech.wireless.enableGraphical should also add the user to the uinput
Date: Fri, 02 Oct 2026 22:01:06 +0000
Message-ID: <191303.c5962160289@nixpkgs.nixlore.dev>
In-Reply-To: <191303@nixpkgs.nixlore.dev>
References: <191303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/191303#issuecomment-5962160289
X-GitHub-Login: Svenum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dedsm is this still the case, if yes I can add it to the new `programs.solaar` module (https://search.nixos.org/options?channel=unstable&query=solaar&type=options) like hits:
`programs.solaar.users = ["user1" "user2"];`
