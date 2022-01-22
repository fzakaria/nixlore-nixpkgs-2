From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abricotine: init at 1.0.0
Date: Sat, 22 Jan 2022 13:08:05 +0000
Message-ID: <148175.rc790141132@nixpkgs.nixlore.dev>
In-Reply-To: <148175.patch.29da98e2061d@nixpkgs.nixlore.dev>
References: <148175@nixpkgs.nixlore.dev> <148175.patch.29da98e2061d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148175#discussion_r790141132
X-GitHub-Login: IvarWithoutBones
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

This version seems to be removed from nixpkgs:
```shell
~ > nix eval nixpkgs\#electron_6
error: electron_6 has been removed in favor of newer versions
```
Could we use a more recent version?
