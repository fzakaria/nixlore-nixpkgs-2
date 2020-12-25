From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vector: 0.10.0 -> 0.11.0
Date: Fri, 25 Dec 2020 04:06:57 +0000
Message-ID: <107557.rc548795154@nixpkgs.nixlore.dev>
In-Reply-To: <107557.rc548792266@nixpkgs.nixlore.dev>
References: <107557@nixpkgs.nixlore.dev> <107557.rc548792266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107557#discussion_r548795154
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/vector/default.nix b/pkgs/tools/misc/vector/default.nix
> @@ -1,42 +1,53 @@
> [...]
> +    owner = "timberio";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "xyk/6WYCzD1IM/jgt+6VT2GTNClE8qdUSEXWQlpY/Bg=";
>    };
>  
> -  cargoSha256 = "Y/vDYXWQ65zZ86vTwP4aCZYCMZuqbz6tpfv4uRkFAzc=";
> +  cargoSha256 = "";

Agreed. I wanted to make it clear that this needs to be updated. But you are perfectly right!
I'll leave this here until the build issue has been solved.
Thanks!
