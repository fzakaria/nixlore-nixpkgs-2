From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gocyclo: 2015-02-08 -> 0.4.0
Date: Sun, 30 Jan 2022 13:12:29 +0000
Message-ID: <157227.rc795180240@nixpkgs.nixlore.dev>
In-Reply-To: <157227.patch.de2b4f1aec70@nixpkgs.nixlore.dev>
References: <157227@nixpkgs.nixlore.dev> <157227.patch.de2b4f1aec70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157227#discussion_r795180240
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/gocyclo/default.nix b/pkgs/development/tools/gocyclo/default.nix
> @@ -1,23 +1,20 @@
> [...]
> +    sha256 = "1s9m5m5p76wcxi5n4diz891kd5db4ll21fsh9fnvvf9w7yrmgdw2";
>    };
>  
> +  vendorSha256 = "0sjjj9z1dhilhpc8pq4154czrb79z9cm044jvn75kxcjv6v5l2m5";
> +
>    meta = with lib; {
>      description = "Calculate cyclomatic complexities of functions in Go source code";
>      homepage = "https://github.com/alecthomas/gocyclo";

```suggestion
    homepage = "https://github.com/fzipp/gocyclo";
```
