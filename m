From: "sarcasticadmin" <sarcasticadmin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] laspy: init at 2.3.0
Date: Wed, 25 Jan 2023 08:22:48 +0000
Message-ID: <212331.rc1086327662@nixpkgs.nixlore.dev>
In-Reply-To: <212331@nixpkgs.nixlore.dev>
References: <212331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212331#discussion_r1086327662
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

What do you think about referring to a particular commit hash here? Ensures reproducibility :slightly_smiling_face:
