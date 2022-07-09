From: "OneDeuxTriSeiGo" <OneDeuxTriSeiGo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] lib: add strings.toIntBase10 to parse zero-padded strings
Date: Sat, 09 Jul 2022 23:56:38 +0000
Message-ID: <173949.rc917320402@nixpkgs.nixlore.dev>
In-Reply-To: <173949.rc917253139@nixpkgs.nixlore.dev>
References: <173949@nixpkgs.nixlore.dev> <173949.rc917253139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173949#discussion_r917320402
X-GitHub-Login: OneDeuxTriSeiGo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/strings.nix b/lib/strings.nix
> @@ -745,24 +745,89 @@ rec {
> [...]
> +
> +       toInt "00024"
> +       => error: Ambiguity in interpretation of 00024 between octal and zero padded integer.
> +
>         toInt "3.14"
>         => error: floating point JSON numbers are not supported
>    */
>    # Obviously, it is a bit hacky to use fromJSON this way.

fair. That was from the original code however I'll remove it.
