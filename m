From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oracle-instantclient, odpic: add aarch64
Date: Fri, 14 Oct 2022 10:04:15 +0000
Message-ID: <195676.rc995585139@nixpkgs.nixlore.dev>
In-Reply-To: <195676.rc995124677@nixpkgs.nixlore.dev>
References: <195676@nixpkgs.nixlore.dev> <195676.rc995124677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195676#discussion_r995585139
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

ugh.
