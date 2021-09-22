From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] electrs: 0.8.11 -> 0.8.12
Date: Wed, 22 Sep 2021 12:50:19 +0000
Message-ID: <138725.r760867427@nixpkgs.nixlore.dev>
In-Reply-To: <138725@nixpkgs.nixlore.dev>
References: <138725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138725#pullrequestreview-760867427
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Dynamic linking succeeds, as evidenced by `ldd` and the reduced binary size.
- The nix-bitcoin [VM test](https://gist.githubusercontent.com/erikarvstedt/cfa63e923311209f6c059bc0aa5c5494/raw/b85d30600652e1dd79a0d20abefcf8392e1b5a38/test-electrs.sh) succeeds.
- The binary works on my production server.

Reviewed-by: erikarvstedt <erikarvstedt@users.noreply.github.com>
