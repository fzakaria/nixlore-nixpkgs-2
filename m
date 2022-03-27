From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dsq: init at 0.9.0
Date: Sun, 27 Mar 2022 13:05:09 +0000
Message-ID: <165927.rc835904895@nixpkgs.nixlore.dev>
In-Reply-To: <165927.patch.9e9ec58470b0@nixpkgs.nixlore.dev>
References: <165927@nixpkgs.nixlore.dev> <165927.patch.9e9ec58470b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165927#discussion_r835904895
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/dsq/default.nix b/pkgs/tools/misc/dsq/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +        | first | second |
> +        +-------+--------+
> +        |     1 | a      |
> +        |     2 | b      |
> +        +-------+--------+
> +        EOF
> +        ${dsq}/bin/dsq --pretty "$out/input.csv" 'select first, second from {}' > "$out/actual.txt"
> +        ${diffutils}/bin/diff "$out/expected.txt" "$out/actual.txt"

Please put this into nativeBuildInputs.
