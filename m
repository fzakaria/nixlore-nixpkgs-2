From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] wordlists: init at unstable-2020-11-23
Date: Fri, 07 May 2021 10:46:43 +0000
Message-ID: <104712.rc628111493@nixpkgs.nixlore.dev>
In-Reply-To: <104712.rc626935282@nixpkgs.nixlore.dev>
References: <104712@nixpkgs.nixlore.dev> <104712.rc626935282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104712#discussion_r628111493
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/wordlists/default.nix b/pkgs/tools/security/wordlists/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +      pname = "security-wordlists";
> +      version = "unstable-2020-11-23";
> +
> +      name = "${pname}-${version}";
> +
> +      paths = wordlistPackages;
> +
> +      dontUnpack = true;

I tested it without it and couldn't detect a difference in the output, therefore I assume that it isn't necessary.
