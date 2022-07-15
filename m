From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rojo: init at 7.2.1
Date: Fri, 15 Jul 2022 14:40:15 +0000
Message-ID: <181022.rc922233135@nixpkgs.nixlore.dev>
In-Reply-To: <181022.rc921717304@nixpkgs.nixlore.dev>
References: <181022@nixpkgs.nixlore.dev> <181022.rc921717304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181022#discussion_r922233135
X-GitHub-Login: SuperSandro2000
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

> 80-char limit.

nixpkgs has no 80 characters line limit and it is stupid in 2022. As long as the line is not very long like ~120-180+ characters and it makes sense to split it up everything is fine.
