From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sway: deterministic .desktop file
Date: Mon, 01 Jun 2020 19:50:10 +0000
Message-ID: <89179.c637067362@nixpkgs.nixlore.dev>
In-Reply-To: <89179@nixpkgs.nixlore.dev>
References: <89179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89179#issuecomment-637067362
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even with https://github.com/rycee/home-manager/pull/1298 one (theoretical) issue remains: When Sway is launched via a login/display manager the following options from the `home-manager` module won't do anything: package, wrapperFeatures, extraSessionCommands, extraOptions (more details in https://github.com/NixOS/nixpkgs/pull/89179#pullrequestreview-421256603).

If that's ok for the maintainers of the `home-manager` module for Sway we could merge this PR.
