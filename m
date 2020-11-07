From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vdirsyncer: deprecate vdirsyncerStable
Date: Sat, 07 Nov 2020 19:10:34 +0000
Message-ID: <103073.rc519208106@nixpkgs.nixlore.dev>
In-Reply-To: <103073.rc519207019@nixpkgs.nixlore.dev>
References: <103073@nixpkgs.nixlore.dev> <103073.rc519207019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103073#discussion_r519208106
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -24016,7 +24016,7 @@ in
>  
>    vdirsyncer = with python3Packages; toPythonApplication vdirsyncer;
>  
> -  vdirsyncerStable = with python3Packages; toPythonApplication vdirsyncerStable;
> +  vdirsyncerStable  = throw "vdirsyncerStable is not supported anymore. Use vdirsyncer instead. For more info, see: https://github.com/NixOS/nixpkgs/issues/103026#issuecomment-723428168";

Done.
