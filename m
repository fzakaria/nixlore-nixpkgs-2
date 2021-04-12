From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python38Packages.weasyprint: broken tests
Date: Mon, 12 Apr 2021 23:14:45 +0000
Message-ID: <118625.c818303050@nixpkgs.nixlore.dev>
In-Reply-To: <118625@nixpkgs.nixlore.dev>
References: <118625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118625#issuecomment-818303050
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's likely we're hitting this: https://github.com/Kozea/WeasyPrint/issues/1333

Locally I tried using the `52.x` branch with the Nix package and while it doesn't fully work yet it's past the point I was at before where it stopped during testing and just uses increasingly more memory.
