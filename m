From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dbus: Add AppArmor support
Date: Mon, 09 Nov 2020 23:53:35 +0000
Message-ID: <102537.c724354636@nixpkgs.nixlore.dev>
In-Reply-To: <102537@nixpkgs.nixlore.dev>
References: <102537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102537#issuecomment-724354636
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ahh a conflict has appeared in the release notes. TBH, if this PR goes to staging it would be best if documentation changes don't. Maybe it should be made as a rule that documentation changes should only be delivered to master or release branches. Also, I did realize this should go into `staging-next`, as I believe GNOME 3.38 is in staging-next currently https://github.com/NixOS/nixpkgs/pull/102739, so u don't want to have to wait a whole staging cycle, or have to port it to master when staging-next gets merged. I hope that makes sense.
