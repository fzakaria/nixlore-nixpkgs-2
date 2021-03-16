From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bats: 1.2.1 -> 1.3.0
Date: Tue, 16 Mar 2021 18:43:50 +0000
Message-ID: <116508.rc595449099@nixpkgs.nixlore.dev>
In-Reply-To: <116508.patch.3c240045d5e2@nixpkgs.nixlore.dev>
References: <116508@nixpkgs.nixlore.dev> <116508.patch.3c240045d5e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116508#discussion_r595449099
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/bats/default.nix b/pkgs/development/interpreters/bats/default.nix
> @@ -22,6 +22,9 @@ stdenv.mkDerivation rec {
>  
>    inherit doCheck;
>    checkPhase = ''
> +    # TODO: reenable this test when fixed

```suggestion
    # TODO: cut if https://github.com/bats-core/bats-core/issues/418 allows
```
I picked at this a little bit to figure out what was going on and opened an issue. I'm not certain it'll result in us being able to drop the skip, but at least we'll have an external reference to monitor for whether this has become actionable :)
