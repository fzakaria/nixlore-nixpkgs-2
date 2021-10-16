From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] crater: init at 4.2.0
Date: Sat, 16 Oct 2021 17:36:21 +0000
Message-ID: <141822.rc730291344@nixpkgs.nixlore.dev>
In-Reply-To: <141822.patch.e04fe1426161@nixpkgs.nixlore.dev>
References: <141822@nixpkgs.nixlore.dev> <141822.patch.e04fe1426161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141822#discussion_r730291344
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/crater/default.nix b/pkgs/servers/web-apps/crater/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +
> +  meta = with lib; {
> +    # description = "";
> +    # license = ;
> +    # homepage = "";
> +    # maintainers = with maintainers; [ ];
> +    platforms = platforms.all;
> +  };

Should add this information. From a quick glance seems like:

- Homepage: https://craterapp.com/
- License: https://spdx.org/licenses/AAL.html
- Description: "Free & Open Source Invoice App for Freelancers & Small Businesses" (From GitHub project)
- Maintainers, you should add yourself or someone else as maintainer of this nix expressions.
