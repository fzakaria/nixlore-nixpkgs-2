From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protobuf3_21: 3.21.2 -> 21.5, update versioning scheme
Date: Wed, 14 Sep 2022 21:25:46 +0000
Message-ID: <191207.rc971310181@nixpkgs.nixlore.dev>
In-Reply-To: <191207.rc971061420@nixpkgs.nixlore.dev>
References: <191207@nixpkgs.nixlore.dev> <191207.rc971061420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191207#discussion_r971310181
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/protobuf/generic-v3-cmake.nix b/pkgs/development/libraries/protobuf/generic-v3-cmake.nix
> @@ -46,7 +46,7 @@ let
>          --replace 'tmpnam(b)' '"'$TMPDIR'/foo"'
>      '';
>  
> -    patches = lib.optionals (lib.versionOlder version "3.22") [
> +    patches = lib.optionals (lib.versionOlder version "22") [

protobuf 3.21 was the only one using the cmake generic builder. So yes :).
