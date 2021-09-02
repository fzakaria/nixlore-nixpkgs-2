From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-generate-config: enable networkmanager by default when wifi cards are found
Date: Thu, 02 Sep 2021 12:03:18 +0000
Message-ID: <136360.c911595904@nixpkgs.nixlore.dev>
In-Reply-To: <136360@nixpkgs.nixlore.dev>
References: <136360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136360#issuecomment-911595904
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are many ways to configure wireless networking: NetworkManager, connman, `networking.wireless` (iwd, wpa_supplicant) and probably more.
I think it would be a better idea to generate a few commented out choices with a small explanation.
