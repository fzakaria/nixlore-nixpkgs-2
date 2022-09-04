From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] paperless: Fix a few papercuts
Date: Sun, 04 Sep 2022 13:19:50 +0000
Message-ID: <189717.c1236340226@nixpkgs.nixlore.dev>
In-Reply-To: <189717@nixpkgs.nixlore.dev>
References: <189717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189717#issuecomment-1236340226
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's a documentation error, I've [fixed it upstream](https://github.com/paperless-ngx/paperless-ngx/pull/1528).
Besides convert and gs, there are [many more binaries](https://github.com/NixOS/nixpkgs/blob/2c4c52179c4490cb88c9ca16074a75c03382c13c/pkgs/applications/office/paperless-ngx/default.nix#L52) that are picked up via `PATH`.
