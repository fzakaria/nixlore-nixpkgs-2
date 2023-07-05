From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uair: 0.5.1 -> 0.6.1
Date: Wed, 05 Jul 2023 12:04:45 +0000
Message-ID: <241602.rc1253007482@nixpkgs.nixlore.dev>
In-Reply-To: <241602.patch.7399c794451f@nixpkgs.nixlore.dev>
References: <241602@nixpkgs.nixlore.dev> <241602.patch.7399c794451f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241602#discussion_r1253007482
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/uair/default.nix b/pkgs/tools/misc/uair/default.nix
> @@ -7,16 +7,16 @@
> [...]
>    pname = "uair";
> -  version = "v0.5.1";
> +  version = "v0.6.1";
>  
>    src = fetchFromGitHub {
>      owner = "metent";
>      repo = pname;
>      rev = version;

```suggestion
    rev = "v${version}";
```
