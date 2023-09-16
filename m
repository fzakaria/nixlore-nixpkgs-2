From: "sifmelcara" <sifmelcara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Krita fails to open, errors with Segmentation fault
Date: Sat, 16 Sep 2023 21:23:07 +0000
Message-ID: <255372.c1722318979@nixpkgs.nixlore.dev>
In-Reply-To: <255372@nixpkgs.nixlore.dev>
References: <255372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255372#issuecomment-1722318979
X-GitHub-Login: sifmelcara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If it also happens with fresh install of NixOS and fresh home folder, then there is probably some issue with your nix configurations, or maybe it is GPU specific. I cannot reproduce on Nvidia and Intel GPU.

Maybe try bisect your nix configuration, or try some other qt based GUI program like `qtcreator`?
