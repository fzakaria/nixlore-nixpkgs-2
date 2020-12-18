From: "andys8" <andys8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tty-share: init at 2.0.0
Date: Fri, 18 Dec 2020 20:21:15 +0000
Message-ID: <98558.rc546071884@nixpkgs.nixlore.dev>
In-Reply-To: <98558.rc545725685@nixpkgs.nixlore.dev>
References: <98558@nixpkgs.nixlore.dev> <98558.rc545725685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98558#discussion_r546071884
X-GitHub-Login: andys8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/tty-share/default.nix b/pkgs/applications/misc/tty-share/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  goPackagePath = "github.com/elisescu/tty-share";
> +
> +  meta = with stdenv.lib; {
> +    homepage = "https://tty-share.com";
> +    description = "Share terminal via browser for remote work or shared sessions";
> +    platforms = platforms.linux;
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ ];

Added
