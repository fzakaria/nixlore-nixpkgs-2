From: "gabyx" <gabyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.gitlab-runner.services.<name>.preBuildScript not usable for container runners
Date: Mon, 05 May 2025 17:08:22 +0000
Message-ID: <214323.c2851682032@nixpkgs.nixlore.dev>
In-Reply-To: <214323@nixpkgs.nixlore.dev>
References: <214323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214323#issuecomment-2851682032
X-GitHub-Login: gabyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following works: ` preBuildScript = "${preBuildScript}/bin/gitlab-runner-pre-build-script";

where `preBuildScript` was generated using `pkgs.writeShellScriptBin` etc.

` -> Closing this issue.
