From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] anewer: init at 0.1.6
Date: Fri, 22 Oct 2021 17:10:17 +0000
Message-ID: <142592.rc734713308@nixpkgs.nixlore.dev>
In-Reply-To: <142592.patch.7db7784f5176@nixpkgs.nixlore.dev>
References: <142592@nixpkgs.nixlore.dev> <142592.patch.7db7784f5176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142592#discussion_r734713308
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/anewer/default.nix b/pkgs/tools/text/anewer/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  };
> +
> +  cargoSha256 = "sha256-LJ0l5CZM5NqdbCZe4ELkYf9EkKyBxL/LrNmFy+JS6gM=";
> +
> +  meta = with lib; {
> +    description = "Append lines from stdin to a file if they don't already exist in the file";
> +    homepage = "https://github.com/ysf/anewer";
> +    license = licenses.gpl3Only;

License seems to be `GPLv3+` according to [README](https://github.com/ysf/anewer/blob/main/README.md#license).

```suggestion
    license = licenses.gpl3Plus;
```
