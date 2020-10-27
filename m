From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chromium: build with upstream llvm & PGO
Date: Tue, 27 Oct 2020 19:42:51 +0000
Message-ID: <101786.r518060261@nixpkgs.nixlore.dev>
In-Reply-To: <101786@nixpkgs.nixlore.dev>
References: <101786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101786#pullrequestreview-518060261
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks! I have two nitpicks though (at least the 1st one needs to be resolved so that running the script doesn't fail - depending on the installed Python libraries). Other than that it LGTM.

> For some reason nixpkgs-review only built the stable variant, the binary runs without issues.

Could be because we only built `chromium` on Hydra (`meta.hydraPlatforms`), not sure though if `nixpkgs-review` considers that.
