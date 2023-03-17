From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cbqn: 2022-11-27 -> 2023-02-01
Date: Fri, 17 Mar 2023 12:28:27 +0000
Message-ID: <221531.rc1140171226@nixpkgs.nixlore.dev>
In-Reply-To: <221531.rc1139506491@nixpkgs.nixlore.dev>
References: <221531@nixpkgs.nixlore.dev> <221531.rc1139506491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221531#discussion_r1140171226
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/bqn/cbqn/default.nix b/pkgs/development/interpreters/bqn/cbqn/default.nix
> @@ -74,43 +66,40 @@ stdenv.mkDerivation rec {
> [...]
>    '';
>  
>    meta = with lib; {
>      homepage = "https://github.com/dzaima/CBQN/";
>      description = "BQN implementation in C";
>      license = licenses.gpl3Plus;
> -    maintainers = with maintainers; [ AndersonTorres sternenseemann synthetica shnarazk ];
> +    maintainers = with maintainers; [

I can't see a reason why the formatter merged one-element lists.

The idea of putting one element per line is precisely reduce future diffs. Merging one-line lists goes against this.

It deserves a bug report...
