From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abricotine: init at 1.0.0
Date: Mon, 24 Jan 2022 13:27:31 +0000
Message-ID: <148175.rc790740240@nixpkgs.nixlore.dev>
In-Reply-To: <148175.rc790141132@nixpkgs.nixlore.dev>
References: <148175@nixpkgs.nixlore.dev> <148175.rc790141132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148175#discussion_r790740240
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1166,6 +1166,10 @@ with pkgs;
>  
>    yaft = callPackage ../applications/terminal-emulators/yaft { };
>  
> +  abricotine = callPackage ../applications/editors/abricotine {
> +    electron = electron_6;

No, that was the version that made it work. Further versions didn't show anything on the interface.

I will close the PR, because the application hasn't brought up new versions.
