From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: QtGreet
Date: Fri, 09 Jun 2023 20:04:00 +0000
Message-ID: <235232.c1585071009@nixpkgs.nixlore.dev>
In-Reply-To: <235232@nixpkgs.nixlore.dev>
References: <235232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/235232#issuecomment-1585071009
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have added (temporarily) qtgreet to my flake. https://github.com/Shawn8901/nix-configuration/commit/978fe0f9cdf5f441bcfe379c1f2662a76feaaca9 feel free to use/copy it if it helps you. I am kind of planning to migrate from sddm to some greetd (as i can not make sddm use Wayland only, sadly the greeter crashes, but that's not a topic for here). Currently it seems to work fine, except that kwallet unlocking does not work.

ps: parts (esp the module) is copied from NUR
