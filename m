From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages: regenerate with node2nix 1.9.0
Date: Tue, 02 Feb 2021 19:27:15 +0000
Message-ID: <110813.c771913775@nixpkgs.nixlore.dev>
In-Reply-To: <110813@nixpkgs.nixlore.dev>
References: <110813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110813#issuecomment-771913775
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@svanderburg yes just revert all changes in ` pkgs/development/compilers/elm/` directory. It should just work once you do so as the previous version was independent of nodePackages. Once this PR is merged I'll open separate PR and unify node-env.nix there and ping you for the review.
