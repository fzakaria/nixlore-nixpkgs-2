From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] angelfish: init at 1.8.0
Date: Mon, 29 Mar 2021 18:13:16 +0000
Message-ID: <115368.c809599726@nixpkgs.nixlore.dev>
In-Reply-To: <115368@nixpkgs.nixlore.dev>
References: <115368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115368#issuecomment-809599726
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please refer to the Nixpkgs manual section about packaging Qt applications, particularly the section labeled "Locating runtime dependencies" regarding wrapQtAppsHook.

It's already being wrapped using `libsForQt5.mkDerivation`.

What seems to be missing is undeclared implicit... something... maybe not even dependencies. Any trick for figuring *that* out, when everything *seems* okay packaging-wise, but without any error things definitely aren't?

It seems the manual would benefit from an _**Identifying** runtime dependencies_ section.
