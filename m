From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.darkdetect: init at 0.8.0
Date: Wed, 27 Sep 2023 22:41:44 +0000
Message-ID: <257434.c1738201733@nixpkgs.nixlore.dev>
In-Reply-To: <257434@nixpkgs.nixlore.dev>
References: <257434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257434#issuecomment-1738201733
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It only detects "light" on my system, even if i use dark mode. This is likely due to the package not depending on and refering to [`gsettings`](https://github.com/albertosottile/darkdetect/blob/64ce54e20be54cc41f85c8c208d35a4137b958d3/darkdetect/_linux_detect.py#L13). Please patch it to a nix-store path
