From: "sarcasticadmin" <sarcasticadmin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] laspy: init at 2.3.0
Date: Thu, 26 Jan 2023 02:16:32 +0000
Message-ID: <212331.rc1087376414@nixpkgs.nixlore.dev>
In-Reply-To: <212331.rc1086327662@nixpkgs.nixlore.dev>
References: <212331@nixpkgs.nixlore.dev> <212331.rc1086327662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212331#discussion_r1087376414
X-GitHub-Login: sarcasticadmin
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

True, well except for https://github.com/NixOS/nixpkgs/blob/b2ca5b4a2ac640aecac6b0053f5e17fdd31d8d06/lib/licenses.nix#L556
