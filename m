From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Glaxnimate: init at 0.5.1
Date: Sun, 08 Jan 2023 12:51:45 +0000
Message-ID: <209669.rc1064137856@nixpkgs.nixlore.dev>
In-Reply-To: <209669.rc1064129024@nixpkgs.nixlore.dev>
References: <209669@nixpkgs.nixlore.dev> <209669.rc1064129024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209669#discussion_r1064137856
X-GitHub-Login: Et7f3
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

seem fine
https://user-images.githubusercontent.com/29592775/211196989-eb008200-0617-4343-acf4-afbc677c892d.png
