From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] antic: init at 0.2.5
Date: Tue, 10 Jan 2023 17:36:46 +0000
Message-ID: <209644.rc1066088337@nixpkgs.nixlore.dev>
In-Reply-To: <209644.patch.441c9277efa1@nixpkgs.nixlore.dev>
References: <209644@nixpkgs.nixlore.dev> <209644.patch.441c9277efa1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209644#discussion_r1066088337
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/antic/default.nix b/pkgs/development/libraries/antic/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "antic";
> +  version = "v0.2.5";
> +
> +  src = fetchFromGitHub {
> +    owner = "flintlib";
> +    repo = pname;
> +    rev = version;

```suggestion
    rev = version;
    rev = "v${version}";
```
