From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] hotspot: add rust demangling support (merge with next hotspot release)
Date: Sun, 15 Aug 2021 00:42:55 +0000
Message-ID: <133655.rc689009823@nixpkgs.nixlore.dev>
In-Reply-To: <133655.patch.979d0bbe72c6@nixpkgs.nixlore.dev>
References: <133655@nixpkgs.nixlore.dev> <133655.patch.979d0bbe72c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133655#discussion_r689009823
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/rustc-demangle/default.nix b/pkgs/development/libraries/rustc-demangle/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    cp -R crates/capi/include $out
> +  '';
> +
> +  meta = {
> +    description = "Rust symbol demangling";
> +    homepage = "https://github.com/alexcrichton/rustc-demangle";
> +    license = with lib.licenses; [ asl20 mit ];
> +    maintainers = with lib.maintainers; [ _1000teslas ];

```suggestion
  meta = with lib; {
    description = "Rust symbol demangling";
    homepage = "https://github.com/alexcrichton/rustc-demangle";
    license = with licenses; [ asl20 mit ];
    maintainers = with maintainers; [ _1000teslas ];
```
