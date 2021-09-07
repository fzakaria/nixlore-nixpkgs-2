From: "zakame" <zakame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] taoup: init at 1.1.14
Date: Tue, 07 Sep 2021 11:47:03 +0000
Message-ID: <136751.rc703438111@nixpkgs.nixlore.dev>
In-Reply-To: <136751.rc703081485@nixpkgs.nixlore.dev>
References: <136751@nixpkgs.nixlore.dev> <136751.rc703081485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136751#discussion_r703438111
X-GitHub-Login: zakame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/taoup/default.nix b/pkgs/tools/misc/taoup/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +        cp taoup-fortune $out/bin
> +        chmod +x $out/bin/taoup-fortune
> +  '';
> +
> +  meta = {
> +    description = "The Tao of Unix Programming (Ruby-powered ANSI colored fortunes)";
> +    homepage = "https://github.com/globalcitizen/taoup";
> +    license = lib.licenses.gpl3;

Yep, this ended up `gpl3Only` now.  Thanks for pointing this out!
