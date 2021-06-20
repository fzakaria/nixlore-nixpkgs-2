From: "musfay" <musfay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] livedl: init at unstable-2021-05-16
Date: Sun, 20 Jun 2021 14:01:53 +0000
Message-ID: <127562.rc654940442@nixpkgs.nixlore.dev>
In-Reply-To: <127562.patch.4396ba534bf3@nixpkgs.nixlore.dev>
References: <127562@nixpkgs.nixlore.dev> <127562.patch.4396ba534bf3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127562#discussion_r654940442
X-GitHub-Login: musfay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/livedl/default.nix b/pkgs/tools/misc/livedl/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "himananiito";
> +    repo = "livedl";
> +    rev = "a8720f1e358e5b0ade6fdeb8aacc00781e6cc504";
> +    sha256 = "1zax215jp6sl47m8ahssyyrbzn96dh74srq9g61jc76sq10xg329";
> +  } + "/src";
> +

```suggestion
  sourceRoot = "source/src";
```
