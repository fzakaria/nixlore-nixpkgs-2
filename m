From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: fix installer profile
Date: Mon, 07 Jun 2021 07:46:50 +0000
Message-ID: <126016.c855685309@nixpkgs.nixlore.dev>
In-Reply-To: <126016@nixpkgs.nixlore.dev>
References: <126016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126016#issuecomment-855685309
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This works but it's actually a bad idea because `nixos-generate-config` will (generally) use incompatible network interface names by default.
