From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] principia: init at unstable-2023-03-21
Date: Thu, 06 Apr 2023 12:01:36 +0000
Message-ID: <222504.rc1159704018@nixpkgs.nixlore.dev>
In-Reply-To: <222504.rc1159117733@nixpkgs.nixlore.dev>
References: <222504@nixpkgs.nixlore.dev> <222504.rc1159117733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222504#discussion_r1159704018
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/principia/default.nix b/pkgs/games/principia/default.nix
> @@ -0,0 +1,98 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Physics-based sandbox game";
> +    homepage = "https://principia-web.se/";
> +    downloadPage = "https://principia-web.se/download";
> +    license = licenses.bsd3;
> +    maintainers = [ maintainers.fgaz ];
> +    platforms = platforms.all;

Done
