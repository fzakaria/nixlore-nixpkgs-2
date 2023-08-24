From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: grafana-agent: ships without web ui
Date: Thu, 24 Aug 2023 17:01:25 +0000
Message-ID: <246742.c1692093526@nixpkgs.nixlore.dev>
In-Reply-To: <246742@nixpkgs.nixlore.dev>
References: <246742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/246742#issuecomment-1692093526
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should prefer yarn simply due to upstream having an `yarn.lock` instead of a `package-lock.json` :)

> Try to respect the package manager originally used by upstream (and use the upstream lock file)

^ https://nixos.org/manual/nixpkgs/stable/#javascript-upstream-package-manager
