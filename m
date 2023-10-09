From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] treewide: make patch urls reproducible
Date: Mon, 09 Oct 2023 06:07:34 +0000
Message-ID: <258431.rc1349886378@nixpkgs.nixlore.dev>
In-Reply-To: <258431.patch.422988830438@nixpkgs.nixlore.dev>
References: <258431@nixpkgs.nixlore.dev> <258431.patch.422988830438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258431#discussion_r1349886378
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/paulstretch/default.nix b/pkgs/applications/audio/paulstretch/default.nix
> @@ -30,8 +30,9 @@ stdenv.mkDerivation {
>    ];
>  
>    patches = [
> +    # https://github.com/paulnasca/paulstretch_cpp/12

```suggestion
    # https://github.com/paulnasca/paulstretch_cpp/pull/12
```

All are missing the /pull/
