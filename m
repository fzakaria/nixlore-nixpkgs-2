From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Glaxnimate: init at 0.5.1
Date: Sun, 08 Jan 2023 12:16:08 +0000
Message-ID: <209669.rc1064132708@nixpkgs.nixlore.dev>
In-Reply-To: <209669.rc1064129024@nixpkgs.nixlore.dev>
References: <209669@nixpkgs.nixlore.dev> <209669.rc1064129024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209669#discussion_r1064132708
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/glaxnimate/default.nix b/pkgs/applications/video/glaxnimate/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    homepage = "https://gitlab.com/mattbas/glaxnimate";
> +    description = "Simple vector animation program.";
> +    license = licenses.gpl3;
> +    maintainers = with maintainers; [ tobiasBora ];
> +    platforms = platforms.linux;

I've no ideas, but as I can't test on darwin I don't know what I should put. Maybe someone from @NixOS/darwin-maintainers can test? Btw @turion do you want to be part of tge maintainers as you certainly use this software more than me?
