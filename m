From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clilol: init at 1.0.4
Date: Fri, 03 Nov 2023 23:20:34 +0000
Message-ID: <240994.rc1382282860@nixpkgs.nixlore.dev>
In-Reply-To: <240994.patch.c97ddafbb279@nixpkgs.nixlore.dev>
References: <240994@nixpkgs.nixlore.dev> <240994.patch.c97ddafbb279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240994#discussion_r1382282860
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

```suggestion
    maintainers = [ maintainers.qbit ];
    mainProgram = "clilol";
```
I think this is the default (= pname), but surprisingly many packages set it explicitly.
