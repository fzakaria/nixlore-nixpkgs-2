From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dnsdist: 1.5.2 -> 1.7.0
Date: Tue, 18 Jan 2022 22:56:54 +0000
Message-ID: <125474.rc787216730@nixpkgs.nixlore.dev>
In-Reply-To: <125474.patch.9dfed5c9aafe@nixpkgs.nixlore.dev>
References: <125474@nixpkgs.nixlore.dev> <125474.patch.9dfed5c9aafe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125474#discussion_r787216730
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/dns/dnsdist/default.nix b/pkgs/servers/dns/dnsdist/default.nix
> @@ -32,10 +39,14 @@ stdenv.mkDerivation rec {
> [...]
> +  };
> +
>    meta = with lib; {
>      description = "DNS Loadbalancer";
>      homepage = "https://dnsdist.org";
>      license = licenses.gpl2;
> -    maintainers = with maintainers; [ SuperSandro2000 ];
> +    maintainers = with maintainers; [ SuperSandro2000 jojosch ];

```suggestion
    maintainers = with maintainers; [ jojosch ];
```
I can't even remember how I ended up here.
