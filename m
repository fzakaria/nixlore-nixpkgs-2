From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openambit: init at 0.5
Date: Mon, 17 Aug 2020 20:04:34 +0000
Message-ID: <95706.rc471745154@nixpkgs.nixlore.dev>
In-Reply-To: <95706.patch.fa2c4ffc2689@nixpkgs.nixlore.dev>
References: <95706@nixpkgs.nixlore.dev> <95706.patch.fa2c4ffc2689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95706#discussion_r471745154
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/openambit/default.nix b/pkgs/applications/misc/openambit/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    mv -v $out/lib/udev/rules.d/libambit.rules \
> +          $out/lib/udev/rules.d/20-libambit.rules
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Helps fetch data from Suunto Ambit GPS watches";
> +    homepage = "https://github.com/openambitproject/openambit/";
> +    license = licenses.gpl3Plus;

At a quick glance through the repo, I don't actually see any license claimed. In that case, it would be unfree.
