From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xsos: init at 0.7.19
Date: Sun, 28 Nov 2021 21:47:29 +0000
Message-ID: <147771.rc757955706@nixpkgs.nixlore.dev>
In-Reply-To: <147771.patch.18bab16610d7@nixpkgs.nixlore.dev>
References: <147771@nixpkgs.nixlore.dev> <147771.patch.18bab16610d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147771#discussion_r757955706
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/xsos/default.nix b/pkgs/os-specific/linux/xsos/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "xsos";
> +  version = "v0.7.19";
> +
> +  src = fetchFromGitHub {
> +    owner = "ryran";
> +    repo = "xsos";
> +    rev = version;

```suggestion
    rev = "v${version}";
```
