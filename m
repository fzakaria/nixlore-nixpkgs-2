From: "ericdallo" <ericdallo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mob: 3.1.3 -> 3.1.5
Date: Fri, 29 Jul 2022 11:47:27 +0000
Message-ID: <183542.rc933153594@nixpkgs.nixlore.dev>
In-Reply-To: <183542.patch.64aeada883fb@nixpkgs.nixlore.dev>
References: <183542@nixpkgs.nixlore.dev> <183542.patch.64aeada883fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183542#discussion_r933153594
X-GitHub-Login: ericdallo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/mob/default.nix b/pkgs/applications/misc/mob/default.nix
> @@ -9,16 +9,16 @@
> [...]
>      repo = pname;
>      rev = "v${version}";
> -    sha256 = "sha256-FOZrwOf3IFnwtqAk0RNwvlTUidqWbo1aopSu6SmmV4k=";
> +    sha256 = "sha256-FnAocL4Lbg/WxvLJuNR8FDBXvxqD2RMkkRvaCKvka8A=";
>    };
>  
> -  vendorSha256 = "sha256-pQpattmS9VmO3ZIQUFn66az8GSmB4IvYhTTCFn6SUmo=";
> +  vendorSha256 = null;

This doesn't seem right
