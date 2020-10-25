From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python37Packages.sshtunnel: 0.1.5 -> 0.2.1
Date: Sun, 25 Oct 2020 13:37:18 +0000
Message-ID: <101630.c716149711@nixpkgs.nixlore.dev>
In-Reply-To: <101630@nixpkgs.nixlore.dev>
References: <101630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101630#issuecomment-716149711
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

azure-cli requires ssh-tunnel 1

```
ERROR: Could not find a version that satisfies the requirement sshtunnel~=0.1.4 (from azure-cli==2.12.1) (from versions: none)
ERROR: No matching distribution found for sshtunnel~=0.1.4 (from azure-cli==2.12.1)                                                                                                         builder for '/nix/store/z1my560rd3zsack2y8722xvlha7g7l74-python3.7-azure-cli-2.12.1.drv' failed with exit code 1
cannot build derivation '/nix/store/av1s969skf13zdx97r9rn15vwh3nch89-env.drv': 1 dependencies couldn't be built
```
