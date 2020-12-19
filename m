From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tty-share: init at 2.0.0
Date: Sat, 19 Dec 2020 19:52:39 +0000
Message-ID: <98558.rc546276086@nixpkgs.nixlore.dev>
In-Reply-To: <98558.patch.fb5b36afc61a@nixpkgs.nixlore.dev>
References: <98558@nixpkgs.nixlore.dev> <98558.patch.fb5b36afc61a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98558#discussion_r546276086
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/tty-share/default.nix b/pkgs/applications/misc/tty-share/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  goPackagePath = "github.com/elisescu/tty-share";
> +
> +  meta = with stdenv.lib; {
> +    homepage = "https://tty-share.com";
> +    description = "Share terminal via browser for remote work or shared sessions";
> +    platforms = platforms.linux;
> +    license = licenses.mit;
> +    maintainers = [ andys8 ];

Something is wrong with ofborg which detects these issues automatically:

```suggestion
    maintainers = with maintainers; [ andys8 ];
```
