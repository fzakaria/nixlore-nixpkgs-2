From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stylish: init at unstable-2022-12-05
Date: Thu, 29 Dec 2022 12:44:16 +0000
Message-ID: <208224.rc1058932040@nixpkgs.nixlore.dev>
In-Reply-To: <208224.patch.e772351a7267@nixpkgs.nixlore.dev>
References: <208224@nixpkgs.nixlore.dev> <208224.patch.e772351a7267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208224#discussion_r1058932040
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/stylish/default.nix b/pkgs/applications/misc/stylish/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    cp "${src}/styli.sh" $out/bin
> +    chmod +x $out/bin/styli.sh
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/thevinter/styli.sh";
> +    description = "A shell script to manage wallpapers";
> +    longDescription = ''

Break this in multiple lines, 80-char limit.
