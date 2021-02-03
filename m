From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] licensor: "Fix" integration test for 2021
Date: Wed, 03 Feb 2021 18:13:55 +0000
Message-ID: <111776.rc569638008@nixpkgs.nixlore.dev>
In-Reply-To: <111776.patch.75a4bdc28c13@nixpkgs.nixlore.dev>
References: <111776@nixpkgs.nixlore.dev> <111776.patch.75a4bdc28c13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111776#discussion_r569638008
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/licensor/default.nix b/pkgs/tools/misc/licensor/default.nix
> @@ -2,21 +2,16 @@
> [...]
>      repo = pname;
> -    rev = "v${version}";
> -    sha256 = "0zr8hcq7crmhrdhwcclc0nap68wvg5kqn5l93ha0vn9xgjy8z11p";
> +    rev = "1897882a708ec6ed65a9569ae0e07d6ea576c652";
> +    sha256 = "0x0lkfrj7jka0p6nx6i9syz0bnzya5z9np9cw09zm1c9njv9mm32";
>    };
>  
> -  patches = [ (fetchpatch {

Please remove fetchpatch from inputs.
