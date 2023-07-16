From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glabels-qt: init at unstable-2021-02-06
Date: Sun, 16 Jul 2023 20:19:35 +0000
Message-ID: <241149.rc1264742024@nixpkgs.nixlore.dev>
In-Reply-To: <241149.rc1264739412@nixpkgs.nixlore.dev>
References: <241149@nixpkgs.nixlore.dev> <241149.rc1264739412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241149#discussion_r1264742024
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

@SuperSandro2000  It's probably not worth commenting, this software was probably never made to work on a Mac.
