From: "pbar1" <pbar1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sapling: init at 0.1.20221118-210929-cfbb68aa
Date: Sun, 20 Nov 2022 06:38:30 +0000
Message-ID: <201798.rc1027234074@nixpkgs.nixlore.dev>
In-Reply-To: <201798.rc1027231085@nixpkgs.nixlore.dev>
References: <201798@nixpkgs.nixlore.dev> <201798.rc1027231085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201798#discussion_r1027234074
X-GitHub-Login: pbar1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/sapling/default.nix b/pkgs/applications/version-management/sapling/default.nix
> @@ -0,0 +1,166 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    description = "A Scalable, User-Friendly Source Control System";
> +    homepage = "https://sapling-scm.com";
> +    license = licenses.gpl2Only;
> +    maintainers = with maintainers; [ pbar ];
> +    platforms = platforms.unix;

It is cryptic, I don't have a darwin device to test on currently so will constrain to linux.
