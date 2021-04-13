From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Revert "nixos/home-assistant: use override before overridePythonAttrs"
Date: Tue, 13 Apr 2021 20:48:25 +0000
Message-ID: <119191.c819044759@nixpkgs.nixlore.dev>
In-Reply-To: <119191@nixpkgs.nixlore.dev>
References: <119191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119191#issuecomment-819044759
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  So we count on the modules default package to have the tests enabled?

No, the other way around. The module package has them disabled by default, if you just pass `pkgs.home-assistant`, like the test does, they'll be enabled.
