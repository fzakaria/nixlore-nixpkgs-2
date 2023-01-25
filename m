From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] laspy: init at 2.3.0
Date: Wed, 25 Jan 2023 17:16:55 +0000
Message-ID: <212331.rc1086928695@nixpkgs.nixlore.dev>
In-Reply-To: <212331.rc1086327662@nixpkgs.nixlore.dev>
References: <212331@nixpkgs.nixlore.dev> <212331.rc1086327662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212331#discussion_r1086928695
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/licenses.nix b/lib/licenses.nix
> @@ -580,6 +580,11 @@ in mkLicense lset) ({
>      fullName = "Licence Art Libre 1.3";
>    };
>  
> +  laspy = {
> +    fullName = "laspy license";
> +    url = "https://github.com/laspy/laspy/blob/master/LICENSE.txt";

The license itself is reproduced by the program when running --help I think
