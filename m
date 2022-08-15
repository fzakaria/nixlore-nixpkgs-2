From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] octoprint: 1.8.1 -> 1.8.2
Date: Mon, 15 Aug 2022 11:44:58 +0000
Message-ID: <185826.c1214922100@nixpkgs.nixlore.dev>
In-Reply-To: <185826@nixpkgs.nixlore.dev>
References: <185826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185826#issuecomment-1214922100
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fails to build for me:
```
error: hash mismatch in fixed-output derivation '/nix/store/hs2wkfqr6gv7czglwjnkqfqr24zfz82d-source.drv':
         specified: sha256-8MUKUayVFbUv5JYpssneaEmK7Q2RlleHJgQsLZQnHa8=
            got:    sha256-uJuGeDS4TnGH1r+6oHtcJDZVGM7hDmkJpB35B1JtqQ0=
error: 1 dependencies of derivation '/nix/store/my28d57aahc78jh243c8hlg3853y9zq0-python3.10-OctoPrint-1.8.2.drv' failed to build
error: 1 dependencies of derivation '/nix/store/x55lj8356chhwli02n9jmm275p0inkxf-review-shell.drv' failed to build
```
did they force-push a tag?
