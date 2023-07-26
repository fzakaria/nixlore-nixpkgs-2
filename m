From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wttrbar: init at 0.3.2
Date: Wed, 26 Jul 2023 16:00:03 +0000
Message-ID: <245546.rc1275187254@nixpkgs.nixlore.dev>
In-Reply-To: <245546.patch.9f8b5828509c@nixpkgs.nixlore.dev>
References: <245546@nixpkgs.nixlore.dev> <245546.patch.9f8b5828509c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245546#discussion_r1275187254
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/wttrbar/default.nix b/pkgs/applications/misc/wttrbar/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    repo = pname;
> +    rev = version;
> +    hash = "sha256-RQeRDu8x6OQAD7VYT7FwBfj8gxn1nj6hP60oCIiuAgg=";
> +  };
> +
> +  cargoHash = "sha256-hJCEA6m/iZuSjWRbbaoJ5ryG0z5U/IWhbEvNAohFyjg=";
> +
> +  meta = with lib; {

```suggestion
  meta = {
```
