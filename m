From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `programs.chromium.extensions` should apply to `pkgs.ungoogled-chromium`
Date: Tue, 25 Jun 2024 10:21:20 +0000
Message-ID: <158449.c2188538148@nixpkgs.nixlore.dev>
In-Reply-To: <158449@nixpkgs.nixlore.dev>
References: <158449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158449#issuecomment-2188538148
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, the officially recommended way for running chrome-store extensions in `chrome://ungoogled-first-run/`, is now https://github.com/NeverDecaf/chromium-web-store

So probably the best way to implement `programs.chromium.extensions` for UC would be to pre-install that extension and somehow configure it with what we want to pull.
