From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] laspy: init at 2.3.0
Date: Fri, 27 Jan 2023 13:23:12 +0000
Message-ID: <212331.rc1088956875@nixpkgs.nixlore.dev>
In-Reply-To: <212331.rc1086327662@nixpkgs.nixlore.dev>
References: <212331@nixpkgs.nixlore.dev> <212331.rc1086327662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212331#discussion_r1088956875
X-GitHub-Login: FRidh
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

this is just a BSD2 license, so no need to add it here.
