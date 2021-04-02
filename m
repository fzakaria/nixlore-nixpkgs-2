From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] md2gemini: init at 1.8.1
Date: Fri, 02 Apr 2021 12:40:24 +0000
Message-ID: <117917.rc606218675@nixpkgs.nixlore.dev>
In-Reply-To: <117917.rc603082805@nixpkgs.nixlore.dev>
References: <117917@nixpkgs.nixlore.dev> <117917.rc603082805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117917#discussion_r606218675
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -4269,6 +4273,13 @@ in {
>  
>    mistune = callPackage ../development/python-modules/mistune { };
>  
> +  mistune_2 = callPackage ../development/python-modules/mistune {
> +    source-info = {
> +      version = "2.0.0a4";
> +      sha256 = "0i6cblmjl58kdmaa21xm0l1ls0kvjpfy45sf73fw3ws6305f628k";

Did it same way as postgresql do.
