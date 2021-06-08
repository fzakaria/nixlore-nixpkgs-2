From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox: use nss without p11-kit
Date: Tue, 08 Jun 2021 22:14:30 +0000
Message-ID: <126271.c857212680@nixpkgs.nixlore.dev>
In-Reply-To: <126271@nixpkgs.nixlore.dev>
References: <126271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126271#issuecomment-857212680
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you also comment out firefox from `nixos/tests/custom-ca.nix`? Otherwise the test will break.
