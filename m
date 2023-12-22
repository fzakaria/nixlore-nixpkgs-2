From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flood-for-transmission: init at 2023-11-17T12-46-13
Date: Fri, 22 Dec 2023 10:06:57 +0000
Message-ID: <241247.c1867492753@nixpkgs.nixlore.dev>
In-Reply-To: <241247@nixpkgs.nixlore.dev>
References: <241247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241247#issuecomment-1867492753
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@al3xtjames the package seems great, but I'm missing documentation for how to use this package. What if you'd add an additional commit with a new option to the `nixos/transmission` service, that adds support for this web UI via `TRANSMISSION_WEB_HOME`? Perhaps in the documentation of that option, you could mention that for users with AppArmor enabled, it won't work, and one has to use an overlay.
