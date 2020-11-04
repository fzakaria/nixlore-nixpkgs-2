From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] coconut: init at 1.4.3
Date: Wed, 04 Nov 2020 00:44:27 +0000
Message-ID: <102675.rc517036610@nixpkgs.nixlore.dev>
In-Reply-To: <102675.rc517035175@nixpkgs.nixlore.dev>
References: <102675@nixpkgs.nixlore.dev> <102675.rc517035175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102675#discussion_r517036610
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/coconut/default.nix b/pkgs/development/python-modules/coconut/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  prePatch = "find . -name '*.py' -print0 | xargs -0 dos2unix";
> +  patches = [
> +    (fetchpatch {
> +      name = "fix-setuptools-version-check.patch";
> +      url = "https://github.com/LibreCybernetics/coconut/commit/2916a087da1e063cc4438b68d4077347fd1ea4a2.patch";
> +      sha256 = "136jbd2rvnifw30y73vv667002nf7sbkm5qyihshj4db7ngysr6q";
> +    })
> +  ];

Ah right, forgot to commit, will amend shortly.
