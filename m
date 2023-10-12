From: "marrobHD" <marrobHD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lxc-container: Why is "LoadCredential=" overwritten
Date: Thu, 12 Oct 2023 14:21:19 +0000
Message-ID: <260670.c1759709870@nixpkgs.nixlore.dev>
In-Reply-To: <260670@nixpkgs.nixlore.dev>
References: <260670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260670#issuecomment-1759709870
X-GitHub-Login: marrobHD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I configured step-ca. I do not use LoadCredential further.

`services.step-ca.intermediatePasswordFile` propagates LoadCredential
See: https://github.com/NixOS/nixpkgs/blob/08a8f7903da8d35dfdd71ded28bcd9032053eba2/nixos/modules/services/security/step-ca.nix#L112C15-L113C15
