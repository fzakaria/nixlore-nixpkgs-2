From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mat2: init at 0.12.0
Date: Fri, 12 Mar 2021 18:10:09 +0000
Message-ID: <116005.c797664946@nixpkgs.nixlore.dev>
In-Reply-To: <116005@nixpkgs.nixlore.dev>
References: <116005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116005#issuecomment-797664946
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made the dolphin integration optional as it increases the closure size by about 500MiB (50%).

I also tried getting the nautilus extension to work by installing `natulis` as well as `nautilus-python` using `nix-env` and putting the script from ` nautilus/mat2.py` in `$out/share/nautilus-python/extensions`. But nautilus didn't even print any error messages. I have no clue how nautilus-python works. Maybe someone from @NixOS/gnome can help?
