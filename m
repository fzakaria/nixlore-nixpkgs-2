From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] update x2go client & server
Date: Thu, 10 Jun 2021 18:51:26 +0000
Message-ID: <126441.rc649440781@nixpkgs.nixlore.dev>
In-Reply-To: <126441.patch.c4100d81bdbf@nixpkgs.nixlore.dev>
References: <126441@nixpkgs.nixlore.dev> <126441.patch.c4100d81bdbf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126441#discussion_r649440781
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/remote/x2goclient/default.nix b/pkgs/applications/networking/remote/x2goclient/default.nix
> @@ -1,20 +1,20 @@
> [...]
> +  version = "4.1.2.2";
>  
> -  src = fetchgit {
> -   url = "git://code.x2go.org/x2goclient.git";
> -   rev = "704c4ab92d20070dd160824c9b66a6d1c56dcc49";
> -   sha256 = "1pndp3lfzwifyxqq0gps3p1bwakw06clbk6n8viv020l4bsfmq5f";
> +  src = fetchurl {
> +    url = "http://code.x2go.org/releases/source/${pname}/${pname}-${version}.tar.gz";

```suggestion
    url = "https://code.x2go.org/releases/source/${pname}/${pname}-${version}.tar.gz";
```
