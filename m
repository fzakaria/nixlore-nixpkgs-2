From: "yanganto" <yanganto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hime: init at unstable-2020-06-27
Date: Fri, 18 Sep 2020 00:45:08 +0000
Message-ID: <98163.rc490637704@nixpkgs.nixlore.dev>
In-Reply-To: <98163.rc490595025@nixpkgs.nixlore.dev>
References: <98163@nixpkgs.nixlore.dev> <98163.rc490595025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98163#discussion_r490637704
X-GitHub-Login: yanganto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/hime/default.nix b/pkgs/tools/inputmethods/hime/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  configureFlags = [ "--disable-lib64" "--disable-qt5-immodule" ];
> +
> +
> +  meta = with stdenv.lib; {
> +    homepage      = "http://hime-ime.github.io/";
> +    downloadPage  = "https://github.com/hime-ime/hime/downloads";
> +    description   = "A useful input method engine for Asia region";
> +    license       = licenses.gpl2Plus;

Thanks for review
