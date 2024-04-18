From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tlpui: init at 1.5.0
Date: Thu, 18 Apr 2024 19:28:23 +0000
Message-ID: <188278.c2065060503@nixpkgs.nixlore.dev>
In-Reply-To: <188278@nixpkgs.nixlore.dev>
References: <188278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188278#issuecomment-2065060503
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

is this still being worked on? i might pick it up over the weekend, but i also understand the inherent flaws of using tlpui, as definitions in nix config will override it. A potential solution would be to have tlpui generate the tlp.conf in /etc/tlp.conf and move the nix module for tlp to use `/etc/tlp.d/*` dropping a file there instead?
