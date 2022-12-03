From: "matthuszagh" <matthuszagh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] vivado: init at 2017.2
Date: Sat, 03 Dec 2022 00:09:17 +0000
Message-ID: <93436.rc1038642054@nixpkgs.nixlore.dev>
In-Reply-To: <93436.rc1037721171@nixpkgs.nixlore.dev>
References: <93436@nixpkgs.nixlore.dev> <93436.rc1037721171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93436#discussion_r1038642054
X-GitHub-Login: matthuszagh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/vivado/default.nix b/pkgs/applications/science/electronics/vivado/default.nix
> @@ -0,0 +1,127 @@
> [...]
> +    CreateProgramGroupShortcuts=0
> +    ProgramGroupFolder=Xilinx Design Tools
> +    CreateShortcutsForAllUsers=0
> +    CreateDesktopShortcuts=0
> +    CreateFileAssociation=0
> +    EOF
> +
> +    ($(pwd)/xsetup --agree 3rdPartyEULA,WebTalkTerms,XilinxEULA --batch Install --config install_config.txt || true) | while read line

I don't know, I didn't write it. But, I suppose I can test what happens when it does fail.
