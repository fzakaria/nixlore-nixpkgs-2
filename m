From: "Zahrun" <Zahrun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Plymouth KCM
Date: Wed, 03 Apr 2024 14:28:28 +0000
Message-ID: <221395.c2034786500@nixpkgs.nixlore.dev>
In-Reply-To: <221395@nixpkgs.nixlore.dev>
References: <221395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221395#issuecomment-2034786500
X-GitHub-Login: Zahrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, the installation of package `kdePackages.plymouth-kcm` brings the kcm module in the system settings.
However, the configuration of plymouth in NixOS afaik can only be done via the options `boot.plymouth.enable`, `boot.plymouth.theme`, and `boot.plymouth.extraConfig`.
Anyway, I will close this issue.
