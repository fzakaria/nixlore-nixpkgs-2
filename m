From: "chvp" <chvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: add --use-substitutes option
Date: Fri, 11 Jun 2021 16:53:37 +0000
Message-ID: <126544.c859714834@nixpkgs.nixlore.dev>
In-Reply-To: <126544@nixpkgs.nixlore.dev>
References: <126544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126544#issuecomment-859714834
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From the discussion in #126525 I don't think the PR actually solves that problem? The copy of the derivations is the one on line 252, which is not changed.
