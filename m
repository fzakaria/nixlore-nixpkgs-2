From: "andrevmatos" <andrevmatos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pritunl-client: refactor, add service and electron app
Date: Thu, 22 Jun 2023 09:23:18 +0000
Message-ID: <238857.c1602306368@nixpkgs.nixlore.dev>
In-Reply-To: <238857@nixpkgs.nixlore.dev>
References: <238857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238857#issuecomment-1602306368
X-GitHub-Login: andrevmatos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@minizilla thanks for the heads-up; in this case, there's no actual [module] service added to the package; I went the route of simply adding the service file to the packages, and letting user add it through `systemd.packages` if desired, so no module file/config to maintain for something so simple as a 3-line service file.
I'll try to ask somebody else to review as well then.
Thanks
