From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/security/wrappers: make well-typed
Date: Wed, 22 Sep 2021 00:24:45 +0000
Message-ID: <126289.c924484716@nixpkgs.nixlore.dev>
In-Reply-To: <126289@nixpkgs.nixlore.dev>
References: <126289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126289#issuecomment-924484716
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not an evaluation failure, per se, it's `hydra-eval-jobs` doing its usual thing of failing inside nlohmann JSON without providing any additional context.
