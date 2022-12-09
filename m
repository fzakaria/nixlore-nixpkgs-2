From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-tally: 1.0.17 -> 1.0.18
Date: Fri, 09 Dec 2022 14:47:36 +0000
Message-ID: <205239.rc1044524415@nixpkgs.nixlore.dev>
In-Reply-To: <205239.rc1044239436@nixpkgs.nixlore.dev>
References: <205239@nixpkgs.nixlore.dev> <205239.rc1044239436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205239#discussion_r1044524415
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-tally/default.nix b/pkgs/development/tools/rust/cargo-tally/default.nix
> @@ -1,21 +1,21 @@
> [...]
>    };
>  
> -  cargoSha256 = "sha256-VHlnRk5EXZjf+EW/clDOFA+ohh9SqJiRvq1xQcP0Wrk=";
> +  cargoSha256 = "sha256-1qtlsItLP8MdxebgktzTr3R4Kq+PBIAiHGaikbQ796E=";
>  
> -  buildInputs = lib.optionals stdenv.isDarwin [
> +  buildInputs = lib.optionals stdenv.isDarwin (with darwin.apple_sdk.frameworks; [
> +    CoreFoundation

if it is required then oh well, whatever
