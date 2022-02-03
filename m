From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gocyclo: 2015-02-08 -> 0.4.0
Date: Thu, 03 Feb 2022 14:49:00 +0000
Message-ID: <157227.rc798639893@nixpkgs.nixlore.dev>
In-Reply-To: <157227.patch.de2b4f1aec70@nixpkgs.nixlore.dev>
References: <157227@nixpkgs.nixlore.dev> <157227.patch.de2b4f1aec70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157227#discussion_r798639893
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/gocyclo/default.nix b/pkgs/development/tools/gocyclo/default.nix
> @@ -1,26 +1,23 @@
> [...]
> +
>    meta = with lib; {
>      description = "Calculate cyclomatic complexities of functions in Go source code";
> -    homepage = "https://github.com/alecthomas/gocyclo";
> +    homepage = "https://github.com/fzipp/gocyclo";
>      license = licenses.bsd3;
>      maintainers = with maintainers; [ kalbasit ];
>      platforms = platforms.linux ++ platforms.darwin;

Let's remove this as suggested in #153464

```suggestion
```
