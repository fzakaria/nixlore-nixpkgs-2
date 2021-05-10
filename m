From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bottom-rs: init at unstable-2021-04-27
Date: Mon, 10 May 2021 22:55:32 +0000
Message-ID: <120937.rc629734112@nixpkgs.nixlore.dev>
In-Reply-To: <120937.patch.0578c69945b5@nixpkgs.nixlore.dev>
References: <120937@nixpkgs.nixlore.dev> <120937.patch.0578c69945b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120937#discussion_r629734112
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/bottom-rs/default.nix b/pkgs/tools/misc/bottom-rs/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  cargoSha256 = "1kgm8lc92lrg09fa2l2ajp92jkfn5n4glpgrvh6xyhhzd4pmgd9w";
> +
> +  meta = with lib; {
> +    description = "Fantastic (maybe) CLI for translating between bottom and human-readable text";
> +    homepage = "https://github.com/bottom-software-foundation/bottom-rs";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ winterqt ];
> +    platforms = platforms.all;

```suggestion
```
