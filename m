From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] photoview: init at 2.3.13
Date: Fri, 29 Sep 2023 08:25:24 +0000
Message-ID: <240207.rc1341065377@nixpkgs.nixlore.dev>
In-Reply-To: <240207.r1650294993@nixpkgs.nixlore.dev>
References: <240207@nixpkgs.nixlore.dev> <240207.r1650294993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240207#discussion_r1341065377
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/photoview/default.nix b/pkgs/servers/photoview/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://photoview.github.io/";
> +    description = "Photo gallery for self-hosted personal servers";
> +    platforms = [ platforms.unix platforms.darwin ];
> +    license = licenses.agpl3Only;
> +    maintainers = with maintainers; [ samw ];

the main binary here appears to be this, right?
```suggestion
    maintainers = with maintainers; [ samw ];
    mainProgram = "photoview-backend";
```
