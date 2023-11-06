From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clilol: init at 1.0.4
Date: Mon, 06 Nov 2023 22:19:12 +0000
Message-ID: <240994.rc1384094892@nixpkgs.nixlore.dev>
In-Reply-To: <240994.rc1382282860@nixpkgs.nixlore.dev>
References: <240994@nixpkgs.nixlore.dev> <240994.rc1382282860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240994#discussion_r1384094892
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/clilol/default.nix b/pkgs/applications/networking/clilol/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    description = "CLI for omg.lol";
> +    homepage = "https://mcornick.dev/clilol/";
> +    changelog = "https://git.mcornick.dev/mcornick/clilol/releases/tag/${version}";
> +    license = licenses.mpl20;
> +    maintainers = [ maintainers.qbit ];

Actually, it appears that mainProgram is mandatory for new packages per https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes.
