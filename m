From: "MayNiklas" <MayNiklas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.PyLaTeX: init at 1.4.2
Date: Sun, 27 Nov 2022 12:28:25 +0000
Message-ID: <203093.c1328236527@nixpkgs.nixlore.dev>
In-Reply-To: <203093@nixpkgs.nixlore.dev>
References: <203093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203093#issuecomment-1328236527
X-GitHub-Login: MayNiklas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since the dependencies are used at runtime, I replaced `BuildInputs` with `propagatedBuildInputs`.
