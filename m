From: "chvp" <chvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] matrix-appservice-slack: 1.11.0 -> 2.0.1
Date: Thu, 06 Oct 2022 12:34:17 +0000
Message-ID: <194726.rc988992140@nixpkgs.nixlore.dev>
In-Reply-To: <194726.rc988960241@nixpkgs.nixlore.dev>
References: <194726@nixpkgs.nixlore.dev> <194726.rc988960241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194726#discussion_r988992140
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/matrix-synapse/matrix-appservice-slack/default.nix b/pkgs/servers/matrix-synapse/matrix-appservice-slack/default.nix
> @@ -1,29 +1,44 @@
> [...]
> -    rev = "1.11.0";
> -    sha256 = "U1EHL1ZwcpCXA9sjya6ry/3Q+gwdQWPUDFN+wp1qjrg=";
> +    rev = version;
> +    hash = "sha256-iUoZO39v5jvskpF3Rrc0sfeNAbRlqiVa6wFOO8yWH5o=";
>    };
> +  packageJSON = ./package.json;
> +  yarnLock = ./yarn.lock;
> +  yarnNix = ./yarn.nix;

done
