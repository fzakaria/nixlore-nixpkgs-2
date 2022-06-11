From: "hamburger1984" <hamburger1984@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hwatch: init at 0.3.6
Date: Sat, 11 Jun 2022 09:44:26 +0000
Message-ID: <177188.rc895002631@nixpkgs.nixlore.dev>
In-Reply-To: <177188.rc894996375@nixpkgs.nixlore.dev>
References: <177188@nixpkgs.nixlore.dev> <177188.rc894996375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177188#discussion_r895002631
X-GitHub-Login: hamburger1984
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/hwatch/default.nix b/pkgs/tools/misc/hwatch/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  meta = with lib; {
> +    homepage = "https://github.com/blackmon/hwatch";
> +    description= "Modern alternative to the watch command";
> +    longDescription = ''
> +      A modern alternative to the watch command, records the differences in execution results and can check this differences at after
> +    '';
> +    license = licenses.mit;
> +    platforms = platforms.linux;

I'll be the maintainer then.
