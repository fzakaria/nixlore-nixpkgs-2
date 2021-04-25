From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treefmt: init at 0.1.1
Date: Sun, 25 Apr 2021 09:18:32 +0000
Message-ID: <120521.rc619782022@nixpkgs.nixlore.dev>
In-Reply-To: <120521.patch.27e8a477c20e@nixpkgs.nixlore.dev>
References: <120521@nixpkgs.nixlore.dev> <120521.patch.27e8a477c20e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120521#discussion_r619782022
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/treefmt/default.nix b/pkgs/development/tools/treefmt/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  cargoSha256 = "08k60gd23yanfraxpbw9hi7jbqgsxz9mv1ci6q9piis5742zlj9s";
> +
> +  meta = {
> +    description = "one CLI to format the code tree";
> +    homepage = "https://github.com/numtide/treefmt";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ zimbatm ];
> +    platforms = lib.platforms.unix;

```suggestion
```

set by buildRustPackage to the right subset of unix.
