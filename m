From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/wireless: reimplement secrets using ext_password_backend
Date: Thu, 24 Oct 2024 05:35:07 +0000
Message-ID: <180872.c2434341479@nixpkgs.nixlore.dev>
In-Reply-To: <180872@nixpkgs.nixlore.dev>
References: <180872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180872#issuecomment-2434341479
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, but `environmentFile` was never meant to substitute stuff other than secrets, even though it could. See [this](https://discourse.nixos.org/t/wifi-hide-email-identitiy-in-eduroam-config/52548/2?u=rnhmjoj) if want to hide SSIDs and other parts of the configuration.
