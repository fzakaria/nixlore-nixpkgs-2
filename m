From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] maintainers/teams: add figsoda, tjni, and winter to rust
Date: Tue, 31 Jan 2023 02:26:50 +0000
Message-ID: <213697.rc1091363042@nixpkgs.nixlore.dev>
In-Reply-To: <213697.patch.e4eb0f103627@nixpkgs.nixlore.dev>
References: <213697@nixpkgs.nixlore.dev> <213697.patch.e4eb0f103627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213697#discussion_r1091363042
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/rustc.nix b/pkgs/development/compilers/rust/rustc.nix
> @@ -211,7 +211,7 @@ in stdenv.mkDerivation rec {
>    meta = with lib; {
>      homepage = "https://www.rust-lang.org/";
>      description = "A safe, concurrent, practical language";
> -    maintainers = with maintainers; [ cstrahan globin havvy ];
> +    maintainers = with maintainers; [ cstrahan globin havvy ] ++ teams.rust;

```suggestion
    maintainers = with maintainers; [ cstrahan globin havvy ] ++ teams.rust.members;
```
