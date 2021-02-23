From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ublock-origin: Init at 1.33.2
Date: Tue, 23 Feb 2021 01:18:03 +0000
Message-ID: <113976.c783795866@nixpkgs.nixlore.dev>
In-Reply-To: <113976@nixpkgs.nixlore.dev>
References: <113976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113976#issuecomment-783795866
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * I felt bad about `bash foo.sh` being less locally-readable than `sh foo.sh`, so I switched to `patchShebangs` & direct invocation to avoid making assumptions about which shell to use.

sh in nixpkgs is not sh or dash anyway. I think in this case it is bash or ash but I am not fully sure which one.
