From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polkadot: 0.2.17 -> 0.8.24
Date: Sat, 26 Sep 2020 19:33:23 +0000
Message-ID: <98785.rc495488093@nixpkgs.nixlore.dev>
In-Reply-To: <98785.patch.5bafcbf7c184@nixpkgs.nixlore.dev>
References: <98785@nixpkgs.nixlore.dev> <98785.patch.5bafcbf7c184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98785#discussion_r495488093
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/polkadot/default.nix b/pkgs/applications/blockchains/polkadot/default.nix
> @@ -1,37 +1,43 @@
> [...]
> +  doCheck = false;
>  
>    meta = with stdenv.lib; {
>      description = "Polkadot Node Implementation";
>      homepage = "https://polkadot.network";
>      license = licenses.gpl3;
> -    maintainers = [ maintainers.akru ];
> +    maintainers = [ maintainers.akru maintainers.andresilva ];

```suggestion
    maintainers = with maintainers; [ akru andresilva ];
```
