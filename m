From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] erigon: 2021.09.02 -> 2021.09.04
Date: Sun, 03 Oct 2021 17:23:02 +0000
Message-ID: <139646.rc720859965@nixpkgs.nixlore.dev>
In-Reply-To: <139646.patch.823397364033@nixpkgs.nixlore.dev>
References: <139646@nixpkgs.nixlore.dev> <139646.patch.823397364033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139646#discussion_r720859965
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/erigon.nix b/pkgs/applications/blockchains/erigon.nix
> @@ -2,16 +2,16 @@
> [...]
> +  version = "2021.09.04";
>  
>    src = fetchFromGitHub {
>      owner = "ledgerwatch";
>      repo = pname;
>      rev = "v${version}";
> -    sha256 = "sha256-0rWyDlZjfsZMOqAXs+mgmgz0m4oIN6bZ6Z9U4jWgR0E=";
> +    sha256 = "sha256:0l0w1badhvlh1rgqzvlmy5k7xhb1nf4f5dmhkl935a5ila08aak3";

```suggestion
    sha256 = "0l0w1badhvlh1rgqzvlmy5k7xhb1nf4f5dmhkl935a5ila08aak3";
```
