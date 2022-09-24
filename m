From: "arcuru" <arcuru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-ninja: init at 0.2.0.1
Date: Sat, 24 Sep 2022 17:12:02 +0000
Message-ID: <192643.rc979276689@nixpkgs.nixlore.dev>
In-Reply-To: <192643.rc979059821@nixpkgs.nixlore.dev>
References: <192643@nixpkgs.nixlore.dev> <192643.rc979059821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192643#discussion_r979276689
X-GitHub-Login: arcuru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/xdg-ninja/default.nix b/pkgs/tools/misc/xdg-ninja/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  meta = with lib; {
> +    description =
> +      "A shell script which checks your $HOME for unwanted files and directories.";
> +    homepage = "https://github.com/b3nj5m1n/xdg-ninja";
> +    license = licenses.mit;
> +    platforms = platforms.all;
> +    maintainers = with maintainers; [ patricksjackson ];
> +    mainProgram = "xdg-ninja";

Good to know, thanks!
