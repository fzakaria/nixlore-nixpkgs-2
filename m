From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] cling: update to 0.9
Date: Mon, 21 Nov 2022 22:18:59 +0000
Message-ID: <202114.c1322724923@nixpkgs.nixlore.dev>
In-Reply-To: <202114@nixpkgs.nixlore.dev>
References: <202114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202114#issuecomment-1322724923
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The last time we did this we _didn't_ need a patched LLVM. Is that still the case?

For ROOT the compilation fails without this one:
https://github.com/NixOS/nixpkgs/blob/3761ba2119fde0972cf4aac48d0b4ccc87c53ab1/pkgs/applications/science/misc/root/default.nix#L59-L67
