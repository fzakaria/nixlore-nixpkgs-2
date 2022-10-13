From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oracle-instantclient, odpic: add aarch64
Date: Thu, 13 Oct 2022 21:08:34 +0000
Message-ID: <195676.rc995124677@nixpkgs.nixlore.dev>
In-Reply-To: <195676.patch.da927920cfb4@nixpkgs.nixlore.dev>
References: <195676@nixpkgs.nixlore.dev> <195676.patch.da927920cfb4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195676#discussion_r995124677
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/oracle-instantclient/default.nix b/pkgs/development/libraries/oracle-instantclient/default.nix
> @@ -22,18 +22,32 @@ let
> [...]
>    }.${stdenv.hostPlatform.system} or throwSystem;
>  
> +  directory = {
> +    x86_64-linux = "1916000";
> +    aarch64-linux = "191000";
> +    x86_64-darwin = "193000";
> +  }.${stdenv.hostPlatform.system} or throwSystem;
> +

```suggestion
```
