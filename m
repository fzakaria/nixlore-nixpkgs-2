From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nix won't escape '%' char in systemd configurations.
Date: Thu, 26 Jan 2023 16:49:08 +0000
Message-ID: <180190.c1405297865@nixpkgs.nixlore.dev>
In-Reply-To: <180190@nixpkgs.nixlore.dev>
References: <180190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/180190#issuecomment-1405297865
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the manual mentions this [right above the example service](https://github.com/NixOS/nixpkgs/issues/180190) and shows how to avoid such expansion. unfortunately we can't just change to escaping systemd metacharacters by default since that might break many configuration with in-tree and out-of-tree services.
