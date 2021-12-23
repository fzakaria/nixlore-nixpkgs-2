From: "koozz" <koozz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.yamlfix: init at 0.7.2
Date: Thu, 23 Dec 2021 08:42:46 +0000
Message-ID: <146994.c1000137223@nixpkgs.nixlore.dev>
In-Reply-To: <146994@nixpkgs.nixlore.dev>
References: <146994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146994#issuecomment-1000137223
X-GitHub-Login: koozz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks a lot @fabaff, it correctly installs now on my NixOS when I use:

```sh
nix-env -f $(git rev-parse --show-toplevel) -iA yamlfix -vvv
```
