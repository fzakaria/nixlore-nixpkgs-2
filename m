From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glabels-qt: init at unstable-2021-02-06
Date: Mon, 24 Jul 2023 09:05:20 +0000
Message-ID: <241149.rc1271963139@nixpkgs.nixlore.dev>
In-Reply-To: <241149.rc1264739412@nixpkgs.nixlore.dev>
References: <241149@nixpkgs.nixlore.dev> <241149.rc1264739412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241149#discussion_r1271963139
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/glabels-qt/default.nix b/pkgs/applications/graphics/glabels-qt/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    description = "GLabels Label Designer (Qt/C++)";
> +    homepage = "https://github.com/jimevins/glabels-qt";
> +    license = licenses.gpl3Only;
> +    maintainers = [ maintainers.matthewcroughan ];
> +    platforms = lib.platforms.unix;

@SuperSandro2000 I've set the platform to Linux, but I don't intend to spend any time getting this working on a Mac, and I'm not sure who else would, so I'm not sure why we should add a TODO.
