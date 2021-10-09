From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginxModules.upload: init at 2.3.0
Date: Sat, 09 Oct 2021 10:44:37 +0000
Message-ID: <139209.rc725470965@nixpkgs.nixlore.dev>
In-Reply-To: <139209.patch.99805ce16739@nixpkgs.nixlore.dev>
References: <139209@nixpkgs.nixlore.dev> <139209.patch.99805ce16739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139209#discussion_r725470965
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/nginx/modules.nix b/pkgs/servers/http/nginx/modules.nix
> @@ -452,6 +452,16 @@ in
>      };
>    };
>  
> +  upload = {
> +    src = fetchFromGitHub {
> +      name = "upload";
> +      owner = "vkholodkov";

Better to use the original source - https://github.com/fdintino/nginx-upload-module
