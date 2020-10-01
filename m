From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] msglint: init at 1.04
Date: Thu, 01 Oct 2020 21:44:17 +0000
Message-ID: <99319.rc498528497@nixpkgs.nixlore.dev>
In-Reply-To: <99319.patch.0df0d506de2f@nixpkgs.nixlore.dev>
References: <99319@nixpkgs.nixlore.dev> <99319.patch.0df0d506de2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99319#discussion_r498528497
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/msglint/default.nix b/pkgs/applications/misc/msglint/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  meta = with stdenv.lib; {
> +    description  = "RFC 822/MIME/DSN/MDN/Tracking-Status message validator.";
> +    homepage     = "https://tools.ietf.org/tools/msglint/";
> +    downloadPage = "https://tools.ietf.org/tools/msglint/";
> +    maintainers  = with maintainers; [ apeyroux ];
> +    license      = licenses.unfree;
> +    platforms    = [ "i686-linux" "x86_64-linux" "x86_64-darwin" ];

On first sight, I do not see any platform limitations in the source code. Thus, I would omit the `platforms` entry.
