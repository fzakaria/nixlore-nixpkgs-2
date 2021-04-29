From: "eduardosm" <eduardosm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.poppler-qt5: 0.24.2 -> 21.1.0
Date: Thu, 29 Apr 2021 09:36:27 +0000
Message-ID: <120798.c829086845@nixpkgs.nixlore.dev>
In-Reply-To: <120798@nixpkgs.nixlore.dev>
References: <120798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120798#issuecomment-829086845
X-GitHub-Login: eduardosm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How did you get it working?

Instead of manually implementing `buildPhase` and `installPhase`, I set `format = "pyproject"`, whose builder automatically calls sip 5. After that, `pythonImportsCheck` worked again. I still couldn't figure out why it didn't work before.
