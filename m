From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bunnyfetch: unstable-2021-06-19 -> 0.2.0
Date: Thu, 02 Dec 2021 00:32:52 +0000
Message-ID: <148223.rc760675816@nixpkgs.nixlore.dev>
In-Reply-To: <148223.r820939586@nixpkgs.nixlore.dev>
References: <148223@nixpkgs.nixlore.dev> <148223.r820939586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148223#discussion_r760675816
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/bunnyfetch/default.nix b/pkgs/tools/misc/bunnyfetch/default.nix
> @@ -2,16 +2,16 @@
> [...]
> +  version = "v0.2.0";
>  
>    src = fetchFromGitHub {
>      owner = "Rosettea";
>      repo = "bunnyfetch";
> -    rev = "24370338b936bae1ebdefea73e8372ac0b4d2858";
> -    sha256 = "09wcffx6ak4djm2lrxq43n27p9qmczng4rf11qpwx3w4w67jvpz9";
> +    rev = version;

```suggestion
    rev = "v${version}";
```
