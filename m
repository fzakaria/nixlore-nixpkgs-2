From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] eget: init at 1.1.0
Date: Wed, 20 Jul 2022 07:59:04 +0000
Message-ID: <182166.rc925295562@nixpkgs.nixlore.dev>
In-Reply-To: <182166.patch.e79d61aacfe7@nixpkgs.nixlore.dev>
References: <182166@nixpkgs.nixlore.dev> <182166.patch.e79d61aacfe7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182166#discussion_r925295562
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/eget/default.nix b/pkgs/tools/misc/eget/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +    };
> +  };
> +
> +  meta = with lib; {
> +    description = "Easily install prebuilt binaries from GitHub";
> +    homepage = "https://github.com/zyedidia/eget";
> +    license = licenses.mit;
> +    platforms = platforms.unix;

That is the default and should not be repeated
