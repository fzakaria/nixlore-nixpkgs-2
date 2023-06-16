From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/gnupg: add systemd configuration
Date: Fri, 16 Jun 2023 11:27:55 +0000
Message-ID: <231108.c1594529336@nixpkgs.nixlore.dev>
In-Reply-To: <231108@nixpkgs.nixlore.dev>
References: <231108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231108#issuecomment-1594529336
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rnhmjoj Good catch, now we can leave:

https://github.com/NixOS/nixpkgs/pull/231108/commits/4bc7ddc9ca84a4e8c8fec9b07118b95de435e12f

until we upgrade gpg again, which will reduce the number of rebuilds here drastically.

Updated with that change.
