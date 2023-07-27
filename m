From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs.formats.toml: fix TOML semantics by upgrading tomlkit
Date: Thu, 27 Jul 2023 02:13:55 +0000
Message-ID: <245440.r1548891895@nixpkgs.nixlore.dev>
In-Reply-To: <245440@nixpkgs.nixlore.dev>
References: <245440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245440#pullrequestreview-1548891895
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Nice! Could you split this into separate commits like this?
1. Remove poetry dependency on tomlkit and set `format = "pyproject" on tomlkit
2. Update tomlkit to 0.11.8
3. Introduce the test case
