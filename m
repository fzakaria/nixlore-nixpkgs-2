From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yash: init at 2.52
Date: Sun, 09 Jan 2022 09:17:21 +0000
Message-ID: <154045.rc780754443@nixpkgs.nixlore.dev>
In-Reply-To: <154045.rc780721339@nixpkgs.nixlore.dev>
References: <154045@nixpkgs.nixlore.dev> <154045.rc780721339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154045#discussion_r780754443
X-GitHub-Login: pennae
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

`maintainers` should also be a list: `with maintainers; [ qbit ]`
