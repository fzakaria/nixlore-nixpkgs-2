From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bottom-rs: init at unstable-2021-04-27
Date: Mon, 10 May 2021 23:33:00 +0000
Message-ID: <120937.rc629747483@nixpkgs.nixlore.dev>
In-Reply-To: <120937.patch.0578c69945b5@nixpkgs.nixlore.dev>
References: <120937@nixpkgs.nixlore.dev> <120937.patch.0578c69945b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120937#discussion_r629747483
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/bottom-rs/default.nix b/pkgs/tools/misc/bottom-rs/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +    owner = "bottom-software-foundation";
> +    repo = pname;
> +    rev = "3451cdadd7c4e64fe8e7f43e986a18628a741dec";
> +    sha256 = "0kr18q80021s1n9zzzff6w6yvbbjnk6zbbabi5b42b0rfv6fnfn2";
> +  };
> +
> +  cargoPatches = [ ./cargo-lock.patch ];
> +  cargoSha256 = "1kgm8lc92lrg09fa2l2ajp92jkfn5n4glpgrvh6xyhhzd4pmgd9w";

```suggestion
  cargoSha256 = "0nyzg6pg69bf9vvc3r5lnhmkb9s1508c1gqcra3y43zffdlwml1y";
```
