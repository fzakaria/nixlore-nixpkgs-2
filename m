From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] docker-buildx: add developer-guy to maintainers list, upgrade docker-buildx to 0.10.4
Date: Tue, 14 Mar 2023 22:52:18 +0000
Message-ID: <221023.rc1136319835@nixpkgs.nixlore.dev>
In-Reply-To: <221023.rc1134601194@nixpkgs.nixlore.dev>
References: <221023@nixpkgs.nixlore.dev> <221023.rc1134601194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221023#discussion_r1136319835
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/docker/buildx.nix b/pkgs/applications/virtualization/docker/buildx.nix
> @@ -2,13 +2,13 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "docker";
>      repo = "buildx";
>      rev = "v${version}";
> -    sha256 = "sha256-nJR+wpWa7y8Mq6WWj1ZH/FRCtar40XP2fwyl1hMgELI=";
> +    sha256 = "sha256-hYEFboZa6RGiy0wr7NEWaf5KCz/O7KGXTc6c9hMmoXk=";
>    };

Thanks!
I should have rephrased my original review slightly differently in hindsight :sweat_smile: 

Please change the commit message from
`docker-buildx: upgrade docker-buildx to 0.10.4`
to
`docker-buildx: 0.9.1 -> 0.10.4`

This way that commit is on par with the [past commits to that file](https://github.com/NixOS/nixpkgs/commits/082e0111a4097d0c90f635ad7bcc43474dfe3bcb/pkgs/applications/virtualization/docker/buildx.nix) and also complies with https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md :)
