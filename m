From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] sierra-gtk-theme: 2019-12-16 -> unstable-2021-05-24
Date: Sun, 16 Jan 2022 18:17:20 +0000
Message-ID: <154574.rc785477761@nixpkgs.nixlore.dev>
In-Reply-To: <154574.rc785458835@nixpkgs.nixlore.dev>
References: <154574@nixpkgs.nixlore.dev> <154574.rc785458835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154574#discussion_r785477761
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/sierra/default.nix b/pkgs/data/themes/sierra/default.nix
> @@ -1,26 +1,67 @@
> [...]
> +  propagatedUserEnvPkgs = [
> +    gtk-engine-murrine
> +  ];
>  
>    installPhase = ''
> +    runHook preInstall
> +
>      patchShebangs .

Done.
