From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] inih: init at r52
Date: Fri, 18 Dec 2020 13:12:20 +0000
Message-ID: <107010.rc545821943@nixpkgs.nixlore.dev>
In-Reply-To: <107010.patch.72f29cde3be7@nixpkgs.nixlore.dev>
References: <107010@nixpkgs.nixlore.dev> <107010.patch.72f29cde3be7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107010#discussion_r545821943
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/inih/default.nix b/pkgs/development/libraries/inih/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    "-Dwith_INIReader=true"
> +  ];
> +
> +  meta = with stdenv.lib; {
> +    description = "Simple .INI file parser in C, good for embedded systems";
> +    homepage = "https://github.com/benhoyt/inih";
> +    changelog = "https://github.com/benhoyt/inih/releases/tag/${version}";
> +    license = licenses.bsd3;

Are you going to maintain this package?
