From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/doc: clean up defaults and examples
Date: Mon, 27 Sep 2021 20:46:43 +0000
Message-ID: <136909.c928263118@nixpkgs.nixlore.dev>
In-Reply-To: <136909@nixpkgs.nixlore.dev>
References: <136909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136909#issuecomment-928263118
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this shouldn't be too strict: it makes sense for some options to have plain English `defaultText`s. See for example [`services.buildkite-agents.<name>.hooksPath`](https://github.com/NixOS/nixpkgs/blob/31ffc50c571e6683e9ecc9dbcbd4a8e9914b4497/nixos/modules/services/continuous-integration/buildkite-agents.nix#L168-L177) or [`services.dnscrypt-proxy2.configFile`](https://github.com/NixOS/nixpkgs/blob/7c1a58a6300663f28bf6ee9835eeb607d648239c/nixos/modules/services/networking/dnscrypt-proxy2.nix#L40-L60).
