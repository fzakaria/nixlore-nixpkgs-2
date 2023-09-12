From: "savannidgerinel" <savannidgerinel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: _1password-gui gray screen on start
Date: Tue, 12 Sep 2023 01:14:47 +0000
Message-ID: <254640.c1714821853@nixpkgs.nixlore.dev>
In-Reply-To: <254640@nixpkgs.nixlore.dev>
References: <254640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/254640#issuecomment-1714821853
X-GitHub-Login: savannidgerinel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is very likely a weirdness in Electron which I have also faced recently. Please try deleting all directories with the name GPUCache in the ~/.config/1Password directory. I've found that this directory can be nested deeper than I expected.
