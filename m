From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ledger-live-desktop: 2.45.0 -> 2.45.1
Date: Fri, 12 Aug 2022 10:39:06 +0000
Message-ID: <186257.rc944337692@nixpkgs.nixlore.dev>
In-Reply-To: <186257.patch.5fa3eea96c15@nixpkgs.nixlore.dev>
References: <186257@nixpkgs.nixlore.dev> <186257.patch.5fa3eea96c15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186257#discussion_r944337692
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/ledger-live-desktop/default.nix b/pkgs/applications/blockchains/ledger-live-desktop/default.nix
> @@ -2,11 +2,11 @@
> [...]
>    pname = "ledger-live-desktop";
> -  version = "2.45.0";
> +  version = "2.45.1";
>  
>    src = fetchurl {
>      url = "https://download.live.ledger.com/${pname}-${version}-linux-x86_64.AppImage";
> -    hash = "sha256-jw4ocBtyxhPhI2GnhL9tbduY4iIQK53vUHB64qSGXKI=";
> +    hash = "sha256-294a7b65067e4c78e2a0e49edc0e34663fb93ad796c44bfe76749b4d433ca8c1=";

SRI hashes should be base64 encoded so this is not a valid hash :-)

```suggestion
    hash = "sha256-KUp7ZQZ+THjioOSe3A40Zj+5OteWxEv+dnSbTUM8qME=";
```
