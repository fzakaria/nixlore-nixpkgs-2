From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.curio: Fix Linux build
Date: Wed, 01 Mar 2023 01:09:40 +0000
Message-ID: <218885.c1449164694@nixpkgs.nixlore.dev>
In-Reply-To: <218885@nixpkgs.nixlore.dev>
References: <218885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218885#issuecomment-1449164694
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you run by any chance kernel 6.0.X? If so you should up or downgrade immediately because the versions from 6.0.16 to 6.0.19 have broken error handling for the bind syscall.
