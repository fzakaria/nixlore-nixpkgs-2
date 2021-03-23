From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tz: init at 0.4
Date: Tue, 23 Mar 2021 17:52:30 +0000
Message-ID: <117383.rc599804199@nixpkgs.nixlore.dev>
In-Reply-To: <117383.patch.f0d4a1ce7d4a@nixpkgs.nixlore.dev>
References: <117383@nixpkgs.nixlore.dev> <117383.patch.f0d4a1ce7d4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117383#discussion_r599804199
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/tz/default.nix b/pkgs/tools/misc/tz/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  pname = "tz";
> +  version = "0.4";
> +
> +  src = fetchFromGitHub {
> +    owner = "oz";
> +    repo = "tz";
> +    rev = "v${version}";
> +    sha256 = "sha256-36nTau7xjABdeUOioHar28cuawFWW3DBaDH0YAvdufI=";

```suggestion
    sha256 = "36nTau7xjABdeUOioHar28cuawFWW3DBaDH0YAvdufI=";
```
