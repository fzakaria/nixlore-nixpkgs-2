From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh_gssapi, openssh_hpn: remove self (aneeshusa) from maintainers
Date: Mon, 03 Jan 2022 17:52:48 +0000
Message-ID: <153359.rc777620942@nixpkgs.nixlore.dev>
In-Reply-To: <153359.patch.aded50da108e@nixpkgs.nixlore.dev>
References: <153359@nixpkgs.nixlore.dev> <153359.patch.aded50da108e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153359#discussion_r777620942
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/openssh/common.nix b/pkgs/tools/networking/openssh/common.nix
> @@ -178,7 +178,7 @@ stdenv.mkDerivation rec {
>      changelog = "https://www.openssh.com/releasenotes.html";
>      license = licenses.bsd2;
>      platforms = platforms.unix ++ platforms.windows;
> -    maintainers = (extraMeta.maintainers or []) ++ (with maintainers; [ eelco aneeshusa ]);
> +    maintainers = (extraMeta.maintainers or []) ++ (with maintainers; [ eelco ]);

```suggestion
    maintainers = extraMeta.maintainers or [];
```
