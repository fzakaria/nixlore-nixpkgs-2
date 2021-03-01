From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-criterion: init at 1.0.0
Date: Mon, 01 Mar 2021 09:52:12 +0000
Message-ID: <114728.rc584575283@nixpkgs.nixlore.dev>
In-Reply-To: <114728.patch.1a96fcd85f70@nixpkgs.nixlore.dev>
References: <114728@nixpkgs.nixlore.dev> <114728.patch.1a96fcd85f70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114728#discussion_r584575283
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-criterion/default.nix b/pkgs/development/tools/rust/cargo-criterion/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Cargo extension for running Criterion.rs benchmarks";
> +    homepage = "https://github.com/bheisler/cargo-criterion";
> +    license = with licenses; [
> +      asl20 # or
> +      mit
> +    ];

```suggestion
    license = with licenses; [ asl20 /* or */ mit ];
```
