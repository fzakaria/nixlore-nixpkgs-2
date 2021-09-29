From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neofetch: apply patch to fix neofetch returning wrong icon theme
Date: Wed, 29 Sep 2021 12:09:04 +0000
Message-ID: <139886.c930115701@nixpkgs.nixlore.dev>
In-Reply-To: <139886@nixpkgs.nixlore.dev>
References: <139886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139886#issuecomment-930115701
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I planned to PR this too since it's been over a month, but I got distracted and you beat me to it slightly_smiling_face
> 
> Would it be better to link to the patch by commit hash instead of PR number so if I push new commits to the branch, it won't invalidate the hash? Like for example:
> 
> ```nix
> fetchpatch {
>   url = "https://github.com/dylanaraps/neofetch/commit/413c32e55dc16f0360f8e84af2b59fe45505f81b.patch";
>   sha256 = "sha256-gmR0SqCZTCKIMJsIa/OoZ/K7qzlntgLJBAZFrScKiFs=";
>   name = "avoid_overwriting_gio_extra_modules_env_var.patch";
> }
> ```

Good point. I've update it.
