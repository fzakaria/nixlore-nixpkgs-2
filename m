From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] qwt: 6.1 -> 6.2
Date: Sat, 26 Mar 2022 13:15:17 +0000
Message-ID: <165335.rc835763897@nixpkgs.nixlore.dev>
In-Reply-To: <165335.patch.47fb5151cb3f@nixpkgs.nixlore.dev>
References: <165335@nixpkgs.nixlore.dev> <165335.patch.47fb5151cb3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165335#discussion_r835763897
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qwt/default.nix b/pkgs/development/libraries/qwt/default.nix
> @@ -28,5 +27,6 @@ stdenv.mkDerivation rec {
>      license = lib.licenses.qwt;
>      platforms = platforms.unix;
>      maintainers = [ maintainers.bjornfor ];
> +    branch = "6";

```suggestion
```
That is old meta. We don't need this.
