From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mattermost: Refactoring and upgrades
Date: Fri, 01 Jul 2022 20:14:40 +0000
Message-ID: <178389.rc912229033@nixpkgs.nixlore.dev>
In-Reply-To: <178389.rc912219846@nixpkgs.nixlore.dev>
References: <178389@nixpkgs.nixlore.dev> <178389.rc912219846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178389#discussion_r912229033
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mattermost/default.nix b/pkgs/servers/mattermost/default.nix
> @@ -1,101 +1,51 @@
> [...]
> -      find $out -type f -exec chmod -x {} \;
> -    '';
> +  meta = with lib; {
> +    description = "Mattermost is an open source platform for secure collaboration across the entire software development lifecycle";
> +    homepage = "https://www.mattermost.org";
> +    license = with licenses; [ agpl3 asl20 ];
> +    maintainers = with maintainers; [ fpletz ryantm numinit kranzes ];
> +    platforms = [ "x86_64-linux" ];

You're right.
