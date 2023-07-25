From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sway: add package-option
Date: Tue, 25 Jul 2023 13:17:13 +0000
Message-ID: <213482.c1649829988@nixpkgs.nixlore.dev>
In-Reply-To: <213482@nixpkgs.nixlore.dev>
References: <213482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213482#issuecomment-1649829988
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't feel this is the cleaner solution and it might fail with `${cfg.package}` where the default config is searched if package is set.
