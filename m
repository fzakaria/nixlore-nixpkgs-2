From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] knockknock: enable on darwin
Date: Thu, 11 Nov 2021 21:18:31 +0000
Message-ID: <145469.rc747823128@nixpkgs.nixlore.dev>
In-Reply-To: <145469.patch.57c2d2787682@nixpkgs.nixlore.dev>
References: <145469@nixpkgs.nixlore.dev> <145469.patch.57c2d2787682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145469#discussion_r747823128
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/knockknock/default.nix b/pkgs/tools/security/knockknock/default.nix
> @@ -1,14 +1,13 @@
> [...]
> +  pname = "knockknock";
> +  version = "2012-09-17";
>  
>    src = fetchFromGitHub {
> -    inherit rev;
>      owner  = "moxie0";
>      repo   = "knockknock";
> +    rev    = "bf14bbff";

```suggestion
    rev    = "bf14bbffc5f1d2105cd1d955dabca26b3faa0db4";
```
