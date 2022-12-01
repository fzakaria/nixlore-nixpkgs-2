From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidia_x11_production: 515.86.01 -> 525.60.11
Date: Thu, 01 Dec 2022 15:30:25 +0000
Message-ID: <203522.c1333942293@nixpkgs.nixlore.dev>
In-Reply-To: <203522@nixpkgs.nixlore.dev>
References: <203522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203522#issuecomment-1333942293
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appears the `525` branch currently breaks the `nvidia-vaapi-driver`, see #203705

If we don't backport this update, then the driver should continue to work for the `production` and `latest` driver releases on the stable channel.
