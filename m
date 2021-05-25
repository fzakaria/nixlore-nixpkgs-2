From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] 1config: init at 0.21.0
Date: Tue, 25 May 2021 01:52:50 +0000
Message-ID: <123716.rc638398609@nixpkgs.nixlore.dev>
In-Reply-To: <123716.rc635541465@nixpkgs.nixlore.dev>
References: <123716@nixpkgs.nixlore.dev> <123716.rc635541465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123716#discussion_r638398609
X-GitHub-Login: SuperSandro2000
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

Can you try building it from source? We prefer it over source downloads.
