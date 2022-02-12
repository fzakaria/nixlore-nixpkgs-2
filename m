From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ipython: enable tests, reformat
Date: Sat, 12 Feb 2022 11:11:55 +0000
Message-ID: <157584.c1037147353@nixpkgs.nixlore.dev>
In-Reply-To: <157584@nixpkgs.nixlore.dev>
References: <157584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157584#issuecomment-1037147353
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like we're just missing a checkInput for darwin.

> E               FileNotFoundError: [Errno 2] No such file or directory: 'pbpaste'

Edit: Apparently that is a Mac thing for clipboard handling. So maybe best to just disable that specific test on darwin.
