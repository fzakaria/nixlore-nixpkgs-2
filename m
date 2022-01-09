From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yash: init at 2.52
Date: Sun, 09 Jan 2022 00:44:34 +0000
Message-ID: <154045.rc780721339@nixpkgs.nixlore.dev>
In-Reply-To: <154045.patch.71930ab2f4cd@nixpkgs.nixlore.dev>
References: <154045@nixpkgs.nixlore.dev> <154045.patch.71930ab2f4cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154045#discussion_r780721339
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/yash/default.nix b/pkgs/shells/yash/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +  meta = with lib; {
> +    description =
> +      "Yet another shell, is a POSIX-compliant command line shell written in C99 (ISO/IEC 9899:1999)";
> +    homepage = "https://yash.osdn.jp/index.html.en";
> +    license = licenses.gpl2;
> +    platforms = platforms.all;
> +    maintainers = maintainers.qbit;

Alphabetical ordering is easier to read.

```suggestion
    maintainers = maintainers.qbit;
    platforms = platforms.all;
```
