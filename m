From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud-client: 3.0.3 -> 3.1.3
Date: Mon, 22 Feb 2021 13:13:16 +0000
Message-ID: <113731.rc580238785@nixpkgs.nixlore.dev>
In-Reply-To: <113731.rc580110388@nixpkgs.nixlore.dev>
References: <113731@nixpkgs.nixlore.dev> <113731.rc580110388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113731#discussion_r580238785
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/nextcloud-client/default.nix b/pkgs/applications/networking/nextcloud-client/default.nix
> @@ -15,20 +15,22 @@
> [...]
>      repo = "desktop";
>      rev = "v${version}";
> -    sha256 = "0idh8i71jivdjjs2y62l22yl3qxwgcr0hf53dad587bzgkkkr223";
> +    sha256 = "sha256-8Ql6tOvWOjAvMJA87WlT9TbpnbciBsjDxRuYlMVi/m8=";
>    };
>  
>    patches = [
> +    # Explicitly copy dbus files into the store dir

Maybe it could be mentioned _why_ this patch is being applied? Is it because dbus is not available at build time? (Just guessing)
