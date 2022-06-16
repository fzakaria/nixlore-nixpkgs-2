From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adenum: init at unstable-2022-04-01
Date: Thu, 16 Jun 2022 21:43:29 +0000
Message-ID: <177914.rc899552848@nixpkgs.nixlore.dev>
In-Reply-To: <177914.rc899463609@nixpkgs.nixlore.dev>
References: <177914@nixpkgs.nixlore.dev> <177914.rc899463609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177914#discussion_r899552848
X-GitHub-Login: fabaff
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

Yes, `john` is a runtime requirement.
