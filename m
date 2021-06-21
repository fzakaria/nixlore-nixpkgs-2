From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-modules: init at 0.5.0
Date: Mon, 21 Jun 2021 20:19:19 +0000
Message-ID: <127692.rc655677302@nixpkgs.nixlore.dev>
In-Reply-To: <127692.patch.8dbab2753beb@nixpkgs.nixlore.dev>
References: <127692@nixpkgs.nixlore.dev> <127692.patch.8dbab2753beb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127692#discussion_r655677302
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-modules/default.nix b/pkgs/development/tools/rust/cargo-modules/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  cargoSha256 = "0m5r36p57w4vw2g3hg12s38ay328swjb0qfl381xwb2xqx10g8kx";
> +
> +  meta = with lib; {
> +    description = "A cargo plugin for showing a tree-like overview of a crate's modules";
> +    homepage = "https://github.com/regexident/cargo-modules";
> +    license = with licenses; [ mpl20 ];
> +    maintainers = with maintainers; [ rvarago ];
> +    platforms = [ "x86_64-linux" ];

```suggestion
```
set by rustPlatform, and this package should also work on any other arch/OS, right?
