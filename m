From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] gitlab: 15.11.6 -> 16.0.1
Date: Tue, 30 May 2023 09:56:33 +0000
Message-ID: <233904.c1568144335@nixpkgs.nixlore.dev>
In-Reply-To: <233904@nixpkgs.nixlore.dev>
References: <233904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233904#issuecomment-1568144335
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have added a `services.gitlab.registry.package` option defaulting to `pkgs.docker-distribution` and `pkgs.gitlab-container-registry` for `system.stateVersion`s >=23.11.

A warning for GitLab >=16.0 module users will be added to ask them to switch to gitlab's container registry fork (and back up their state before doing that).

Packages built for `x86_64-linux` and the NixOS test has passed. Rebased against master and marking this now as ready for review :)
