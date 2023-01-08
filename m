From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Glaxnimate: init at 0.5.1
Date: Sun, 08 Jan 2023 11:51:49 +0000
Message-ID: <209669.rc1064129024@nixpkgs.nixlore.dev>
In-Reply-To: <209669.patch.113aa0602350@nixpkgs.nixlore.dev>
References: <209669@nixpkgs.nixlore.dev> <209669.patch.113aa0602350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209669#discussion_r1064129024
X-GitHub-Login: turion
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

Sure it doesn't build on darwin? There are installation instructions for macOS: https://gitlab.com/mattbas/glaxnimate#macos Maybe it works with some simple darwin-specific CMAKE flags?
