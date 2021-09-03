From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installing any gcc version also installs version 10 and defaults to the latter
Date: Fri, 03 Sep 2021 02:05:47 +0000
Message-ID: <127249.c912195730@nixpkgs.nixlore.dev>
In-Reply-To: <127249@nixpkgs.nixlore.dev>
References: <127249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127249#issuecomment-912195730
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not helpful if you need to use `nix-shell -p`, but if you're okay with creating a .nix file, you could use `stdenvNoCC.mkDerivation`.
