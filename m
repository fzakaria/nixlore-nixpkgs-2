From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glabels-qt: init at unstable-2021-02-06
Date: Mon, 24 Jul 2023 15:29:52 +0000
Message-ID: <241149.rc1272426315@nixpkgs.nixlore.dev>
In-Reply-To: <241149.rc1264739412@nixpkgs.nixlore.dev>
References: <241149@nixpkgs.nixlore.dev> <241149.rc1264739412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241149#discussion_r1272426315
X-GitHub-Login: SuperSandro2000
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

That's fine, I just wanted you to replace the TODO with an actual comment so that people at least have an idea why this failed.
