From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rojo: init at 7.2.1
Date: Fri, 15 Jul 2022 00:45:13 +0000
Message-ID: <181022.rc921717304@nixpkgs.nixlore.dev>
In-Reply-To: <181022.patch.fd52dd07804b@nixpkgs.nixlore.dev>
References: <181022@nixpkgs.nixlore.dev> <181022.patch.fd52dd07804b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181022#discussion_r921717304
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rojo/default.nix b/pkgs/development/tools/rojo/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  buildInputs = [
> +    openssl
> +  ];
> +
> +  meta = with lib; {
> +    description = "Project management tool for Roblox";
> +    longDescription = "Rojo is a tool designed to enable Roblox developers to use professional-grade software engineering tools.";

Span the long descriptions to multiple lines, 80-char limit. 
It makes the long description more readable.
