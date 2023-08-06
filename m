From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hostmux: init at 1.4.0
Date: Sun, 06 Aug 2023 02:42:17 +0000
Message-ID: <247328.rc1285144895@nixpkgs.nixlore.dev>
In-Reply-To: <247328.patch.3e6408a569d3@nixpkgs.nixlore.dev>
References: <247328@nixpkgs.nixlore.dev> <247328.patch.3e6408a569d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247328#discussion_r1285144895
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/hostmux/default.nix b/pkgs/tools/misc/hostmux/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  buildInputs = [ openssh tmux ];
> +
> +  src = fetchFromGitHub {
> +    owner = "hukl";
> +    repo = pname;
> +    rev = version;
> +    sha256 = "0h1wcbzlckjzg0y2lljf840kxvqzv5c6snn5bcbcpp0lbd07plx1";

Please use SRI hash.

```suggestion
    hash = "sha256-odN7QFsU3MsWW8VabVjZH+8+AUFOUio8eF9ORv9iPEA=";
```
