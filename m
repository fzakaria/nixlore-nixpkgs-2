From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stunnel: 5.64 -> 5.65
Date: Fri, 29 Jul 2022 18:00:57 +0000
Message-ID: <183617.rc933502882@nixpkgs.nixlore.dev>
In-Reply-To: <183617.patch.57582ddfd863@nixpkgs.nixlore.dev>
References: <183617@nixpkgs.nixlore.dev> <183617.patch.57582ddfd863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183617#discussion_r933502882
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/stunnel/default.nix b/pkgs/tools/networking/stunnel/default.nix
> @@ -2,12 +2,12 @@
> [...]
> +  version = "5.65";
>  
>    src = fetchurl {
>      url    = "https://www.stunnel.org/downloads/${pname}-${version}.tar.gz";
> -    sha256 = "sha256-7r5T7RFrpDsueGdisMK5FRHnt0hXrUdlgk5xmeb6+IM=";
> -    # please use the contents of "https://www.stunnel.org/downloads/${name}.tar.gz.sha256",
> +    sha256 = "60c500063bd1feff2877f5726e38278c086f96c178f03f09d264a2012d6bf7fc";
> +    # please use the contents of "https://www.stunnel.org/downloads/${pname}-${version}.tar.gz.sha256",

```suggestion
    # please use the contents of "https://www.stunnel.org/downloads/stunnel-${version}.tar.gz.sha256",
```
