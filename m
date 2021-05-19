From: "DaveWM" <DaveWM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] 1config: init at 0.21.0
Date: Wed, 19 May 2021 20:43:36 +0000
Message-ID: <123716.rc635571252@nixpkgs.nixlore.dev>
In-Reply-To: <123716.rc635541465@nixpkgs.nixlore.dev>
References: <123716@nixpkgs.nixlore.dev> <123716.rc635541465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123716#discussion_r635571252
X-GitHub-Login: DaveWM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/1config/default.nix b/pkgs/tools/misc/1config/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "A tool and a library to manage application secrets and configuration safely and effectively";
> +    homepage = "https://github.com/BrunoBonacci/1config";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ davewm ];
> +    platforms = platforms.linux;

I'm not sure, in the repo it looks like there are 2 separate builds but I'm not sure how they differ: https://github.com/BrunoBonacci/1config/blob/master/1config-cli/project.clj#L65. I'll look into it further tomorrow :)
