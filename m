From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] beamerpresenter: 0.2.1 -> 0.2.2
Date: Sat, 02 Apr 2022 19:20:33 +0000
Message-ID: <166932.rc841110192@nixpkgs.nixlore.dev>
In-Reply-To: <166932.patch.0377df4ca2f9@nixpkgs.nixlore.dev>
References: <166932@nixpkgs.nixlore.dev> <166932.patch.0377df4ca2f9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166932#discussion_r841110192
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/beamerpresenter/default.nix b/pkgs/applications/office/beamerpresenter/default.nix
> @@ -1,44 +1,67 @@
> [...]
> +    "-DQT_VERSION_MAJOR=${qt_version}"
> +  ];
>  
>    meta = with lib; {
> -    description = "Modular multi screen pdf presentation software respecting your window manager";
> +    description = "Modular multi screen pdf presentation viewer";
>      homepage = "https://github.com/stiglers-eponym/BeamerPresenter";
>      license = licenses.agpl3Plus;

For the dual licensing:

```suggestion
    license = with licenses; [ agpl3 gpl3Plus ];
```
