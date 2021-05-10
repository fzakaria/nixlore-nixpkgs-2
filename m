From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wpa_supplicant service fails at boot, but starts fine after boot (with systemctl start wpa_supplicant)
Date: Mon, 10 May 2021 15:00:54 +0000
Message-ID: <101963.c836807247@nixpkgs.nixlore.dev>
In-Reply-To: <101963@nixpkgs.nixlore.dev>
References: <101963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101963#issuecomment-836807247
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe we should make `interfaces` a required attribute until this is fixed properly?

Following NixOS manual this is quite a surprising failure.
