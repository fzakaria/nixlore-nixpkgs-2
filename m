From: "heyimnova" <heyimnova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] quickgui: init at 1.2.8
Date: Sat, 18 Feb 2023 05:11:57 +0000
Message-ID: <216843.rc1110615371@nixpkgs.nixlore.dev>
In-Reply-To: <216843.rc1110537698@nixpkgs.nixlore.dev>
References: <216843@nixpkgs.nixlore.dev> <216843.rc1110537698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216843#discussion_r1110615371
X-GitHub-Login: heyimnova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/quickgui/default.nix b/pkgs/applications/virtualization/quickgui/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    description = "A Flutter frontend for quickemu";
> +    homepage = "https://github.com/quickemu-project/quickgui";
> +    downloadPage = "https://github.com/quickemu-project/quickgui/releases/tag/v${version}";
> +    changelog = "https://github.com/quickemu-project/quickgui/compare/v1.2.7...v1.2.8";
> +    maintainers = [ maintainers.heyimnova ];
> +    mainProgram = "quickgui";
> +    platforms = platforms.linux;
> +    sourceProvenance = [ sourceTypes.binaryNativeCode ];

I did try to use mkFlutterApp but it didn't work and there seems to be no documentation for building Flutter applications with Nix, I did find two threads in the NixOS forums however neither of them could work out what to do in their own cases.
