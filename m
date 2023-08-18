From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mommy: init at 1.2.3
Date: Fri, 18 Aug 2023 22:01:04 +0000
Message-ID: <250034.rc1298892056@nixpkgs.nixlore.dev>
In-Reply-To: <250034.patch.c66b43deecbb@nixpkgs.nixlore.dev>
References: <250034@nixpkgs.nixlore.dev> <250034.patch.c66b43deecbb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250034#discussion_r1298892056
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/mommy/default.nix b/pkgs/tools/misc/mommy/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +  # usage:
> +  # pkgs.mommy.override {
> +  #  mommySettings.sweetie = "catgirl";
> +  # }
> +  #
> +  # $ mommy
> +  # who's my good catgirl~
> +, mommySettings ? null

Are there any other packages that configure settings like this? I'm not sure how useful this would be since it requires people to check the `default.nix` of mommy.
