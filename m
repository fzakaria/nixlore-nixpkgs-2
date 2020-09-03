From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] svlint: init at 0.4.7
Date: Thu, 03 Sep 2020 21:26:57 +0000
Message-ID: <96986.rc483263238@nixpkgs.nixlore.dev>
In-Reply-To: <96986.patch.56c378d602fd@nixpkgs.nixlore.dev>
References: <96986@nixpkgs.nixlore.dev> <96986.patch.56c378d602fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96986#discussion_r483263238
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/svlint/default.nix b/pkgs/development/tools/analysis/svlint/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "0gn68achvhyxljvhw5rwraxjcgdwrl1bwbsn596ka15nrk4lwb34";
> +  };
> +
> +  cargoSha256 = "0v94zsh4jhzjnqbkgwn8rjbs72i5cw2nmkwn7xhdbbwxh17a88x4";
> +
> +  meta = with lib; {
> +    description = "SystemVerilog linter.";

description shouldn't have a period
```suggestion
    description = "SystemVerilog linter";
```
