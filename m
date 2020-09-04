From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openambit: init at 0.5
Date: Fri, 04 Sep 2020 13:35:57 +0000
Message-ID: <95706.rc483619676@nixpkgs.nixlore.dev>
In-Reply-To: <95706.rc471745154@nixpkgs.nixlore.dev>
References: <95706@nixpkgs.nixlore.dev> <95706.rc471745154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95706#discussion_r483619676
X-GitHub-Login: rycee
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

There are a few COPYING files in the sub-projects that states GPL-3. Also the file headers states GPL-3.
