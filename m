From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zxfer: init at 1.1.7
Date: Fri, 06 Jan 2023 21:27:48 +0000
Message-ID: <208338.rc1063817271@nixpkgs.nixlore.dev>
In-Reply-To: <208338.patch.72d43ddf5280@nixpkgs.nixlore.dev>
References: <208338@nixpkgs.nixlore.dev> <208338.patch.72d43ddf5280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208338#discussion_r1063817271
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/system/zxfer/default.nix b/pkgs/applications/system/zxfer/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  pname = "zxfer";
> +  version = "1.1.7";
> +
> +  src = fetchFromGitHub {
> +    owner = "allanjude";
> +    repo = pname;

```suggestion
    repo = "zxfer";
```

It is not so much useful to parameterize the pname.
