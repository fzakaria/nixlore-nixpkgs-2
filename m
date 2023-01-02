From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] filegive: 0.7.4 -> unstable-2022-05-29
Date: Mon, 02 Jan 2023 21:08:07 +0000
Message-ID: <206405.rc1060189075@nixpkgs.nixlore.dev>
In-Reply-To: <206405.patch.4ad0355b576e@nixpkgs.nixlore.dev>
References: <206405@nixpkgs.nixlore.dev> <206405.patch.4ad0355b576e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206405#discussion_r1060189075
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/filegive/default.nix b/pkgs/tools/networking/filegive/default.nix
> @@ -1,23 +1,24 @@
> [...]
>  
>    meta = with lib; {
>      homepage = "https://viric.name/cgi-bin/filegive";
>      description = "Easy p2p file sending program";
>      license = licenses.agpl3Plus;
> -    maintainers = [ maintainers.viric ];
> +    maintainers = with maintainers; [ viric ];
>      platforms = platforms.unix;

```suggestion
```
that is the default
