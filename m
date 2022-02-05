From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensnitch, opensnitch-ui: 1.4.3 -> 1.5.0
Date: Sat, 05 Feb 2022 22:17:21 +0000
Message-ID: <158107.rc800105246@nixpkgs.nixlore.dev>
In-Reply-To: <158107.rc799928027@nixpkgs.nixlore.dev>
References: <158107@nixpkgs.nixlore.dev> <158107.rc799928027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158107#discussion_r800105246
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/opensnitch/ui.nix b/pkgs/tools/networking/opensnitch/ui.nix
> @@ -48,6 +50,8 @@ python3Packages.buildPythonApplication rec {
>    dontWrapQtApps = true;
>    makeWrapperArgs = [ "\${qtWrapperArgs[@]}" ];
>  
> +  doCheck = false; # checks fail for now

If that's the case, do we mind updating the comment to reflect that.
