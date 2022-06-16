From: "kenranunderscore" <kenranunderscore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adenum: init at unstable-2022-04-01
Date: Thu, 16 Jun 2022 19:41:17 +0000
Message-ID: <177914.rc899463609@nixpkgs.nixlore.dev>
In-Reply-To: <177914.patch.6d1ce6d1fdc5@nixpkgs.nixlore.dev>
References: <177914@nixpkgs.nixlore.dev> <177914.patch.6d1ce6d1fdc5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177914#discussion_r899463609
X-GitHub-Login: kenranunderscore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/adenum/default.nix b/pkgs/tools/security/adenum/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +
> +  propagatedBuildInputs = with python3.pkgs; [
> +    impacket
> +    pwntools
> +    ldap
> +  ] ++ [
> +    john
> +  ];

Just out of curiosity: is this separation because `john` is not in `python3.pkgs`?
