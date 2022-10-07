From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sord: unstable-2021-01-12 -> 0.16.14
Date: Fri, 07 Oct 2022 23:23:23 +0000
Message-ID: <194796.rc990548298@nixpkgs.nixlore.dev>
In-Reply-To: <194796.patch.b78bf087ed7e@nixpkgs.nixlore.dev>
References: <194796@nixpkgs.nixlore.dev> <194796.patch.b78bf087ed7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194796#discussion_r990548298
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/sord/default.nix b/pkgs/development/libraries/sord/default.nix
> @@ -1,31 +1,42 @@
> [...]
> +    meson
> +    ninja
> +    pkg-config
> +    python3
> +  ];
>    buildInputs = [ pcre ];
>    propagatedBuildInputs = [ serd ];
> -  dontAddWafCrossFlags = true;

Did you try cross-compiling? Or why is this flag removed?
