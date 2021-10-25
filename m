From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.hg-git: init at 0.10.2
Date: Mon, 25 Oct 2021 03:44:47 +0000
Message-ID: <142789.r787627202@nixpkgs.nixlore.dev>
In-Reply-To: <142789@nixpkgs.nixlore.dev>
References: <142789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142789#pullrequestreview-787627202
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some comments apply to `default.nix` and `0.8.12.nix`.

The upstream repo contains [tests](https://foss.heptapod.net/mercurial/hg-git/-/tree/branch/default/tests). Could you please check if we can run them? Perhaps it's required to pull the source from GitLab (`fetchFromGitLab`).

Please add `pythonImportsCheck` as additional safe-guard.
