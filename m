From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/security/wrappers: make well-typed
Date: Thu, 10 Jun 2021 07:47:44 +0000
Message-ID: <126289.c858395564@nixpkgs.nixlore.dev>
In-Reply-To: <126289@nixpkgs.nixlore.dev>
References: <126289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126289#issuecomment-858395564
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How do you feel about pulling this related PR in together with this?

Uhm, I don't want to break compatibility too much: I'm already changing the default ownership which could cause trouble for modules outside Nixpkgs.

Checking only files under /nix/store should be safe enough, though.
