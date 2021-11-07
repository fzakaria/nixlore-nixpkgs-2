From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgs/applications: rename name to pname&version part 1
Date: Sun, 07 Nov 2021 00:09:25 +0000
Message-ID: <144949.rc744182638@nixpkgs.nixlore.dev>
In-Reply-To: <144949.patch.fa5e6836400e@nixpkgs.nixlore.dev>
References: <144949@nixpkgs.nixlore.dev> <144949.patch.fa5e6836400e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144949#discussion_r744182638
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/bluefish/default.nix b/pkgs/applications/editors/bluefish/default.nix
> @@ -1,24 +1,41 @@
> [...]
> +  ];
>  
>    meta = with lib; {
>      description = "A powerful editor targeted towards programmers and webdevelopers";
>      homepage = "http://bluefish.openoffice.nl/";
>      license = licenses.gpl3Plus;
> -    maintainers = [maintainers.vbgl];
> +    maintainers = [ maintainers.vbgl ];

```suggestion
    maintainers = with maintainers; [ vbgl ];
```
