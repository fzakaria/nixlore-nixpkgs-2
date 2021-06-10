From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] Adding TypeDB
Date: Thu, 10 Jun 2021 08:07:11 +0000
Message-ID: <125350.rc648949857@nixpkgs.nixlore.dev>
In-Reply-To: <125350.rc644908412@nixpkgs.nixlore.dev>
References: <125350@nixpkgs.nixlore.dev> <125350.rc644908412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125350#discussion_r648949857
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/typedb/default.nix b/pkgs/servers/typedb/default.nix
> @@ -0,0 +1,97 @@
> [...]
> +    22c22
> +    < server.logs=server/logs/
> +    ---
> +    > server.logs=${server-logs}
> +    24c24
> +    < server.port=1729
> +    ---
> +    > server.port=${server-port}

Is it possible to specify properties or property files at runtime?
