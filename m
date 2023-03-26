From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Draupnir: init at 1.85.1
Date: Sun, 26 Mar 2023 06:18:54 +0000
Message-ID: <222939.r1357948551@nixpkgs.nixlore.dev>
In-Reply-To: <222939@nixpkgs.nixlore.dev>
References: <222939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222939#pullrequestreview-1357948551
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This successfully builds for me on x86_64-linux and aarch64-linux. I did not try the module.

This should be rebased such that this PR has the following commits (in this order):
1. maintainers: add Rory
2. lib/licenses: add CSL
3. draupnir: init at 1.81.1 (which adds the package with its update script and adds it to the package lists)
4. nixos/draupnir: init (which adds the module with the documentation and adds it to the module list)
