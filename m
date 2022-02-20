From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild is doing something bizarre if I run it from /run/opengl-driver/lib
Date: Sun, 20 Feb 2022 15:10:19 +0000
Message-ID: <144811.c1046258562@nixpkgs.nixlore.dev>
In-Reply-To: <144811@nixpkgs.nixlore.dev>
References: <144811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144811#issuecomment-1046258562
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing this since https://github.com/NixOS/nixpkgs/pull/153515 is merged and there doesn't seem any new reports of this issue happening.

Not the best solution, and we still have some issues in this part (e.g.: we shouldn't ever get in a state that we can't build a new generation), however there are other open issues for these.
