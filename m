From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Migrate existing usages of fixup_yarn_lock with fixup-yarn-lock from prefetch-yarn-deps
Date: Sat, 04 May 2024 19:56:58 +0000
Message-ID: <240174.c2094362839@nixpkgs.nixlore.dev>
In-Reply-To: <240174@nixpkgs.nixlore.dev>
References: <240174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/240174#issuecomment-2094362839
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Packages that haven't been migrated:
* `insulator2` #323882 
* `crabfit-frontend` #323883
* `tetrio-desktop`(specifically the `tetrio-plus.nix` file, as the package itself doesn't use it) #323884 

Would there be a way/an incentive to disallow new packages from using `fixup_yarn_lock`?  Alternatively, once all usages of it are removed from the tree, is there any reason to keep it around? If there is a reason, should there be a deprecation notice added when fixup_yarn_lock is used?
