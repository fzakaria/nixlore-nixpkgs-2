From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] csview: init at 0.3.1
Date: Tue, 09 Feb 2021 00:14:12 +0000
Message-ID: <98180.rc572467935@nixpkgs.nixlore.dev>
In-Reply-To: <98180.patch.1848472cfa85@nixpkgs.nixlore.dev>
References: <98180@nixpkgs.nixlore.dev> <98180.patch.1848472cfa85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98180#discussion_r572467935
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/csview/default.nix b/pkgs/tools/text/csview/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "1956vjs210i9xli6dzr6afbz4z4c76m5iplrisznshky1ac19yk6";
> +  };
> +
> +  cargoSha256 = "0w3rs56jbqx4b38fj5wkshkx626zii515mklwyy10cfwm6icnklf";
> +
> +  meta = with stdenv.lib; {

```suggestion
  meta = with lib; {
```

stdenv.lib got recently deprecated.
