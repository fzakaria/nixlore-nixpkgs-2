From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vhdl-ls: init at 0.64.0
Date: Wed, 22 Mar 2023 12:13:47 +0000
Message-ID: <222395.rc1144713563@nixpkgs.nixlore.dev>
In-Reply-To: <222395.patch.b6a8afe44838@nixpkgs.nixlore.dev>
References: <222395@nixpkgs.nixlore.dev> <222395.patch.b6a8afe44838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222395#discussion_r1144713563
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/language-servers/vhdl-ls/default.nix b/pkgs/development/tools/language-servers/vhdl-ls/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +  postInstall = ''
> +    mkdir -p $out/lib/rust_hdl
> +    cp -r vhdl_libraries $out/lib/rust_hdl
> +  '';
> +
> +  meta = with lib; {
> +    description = "a fast VHDL language server";

```suggestion
    description = "A fast VHDL language server and analysis library written in Rust";
```
First letter is uppercase.

The `written in Rust`, I don't care. Took from upstream. (Feel free to not include it.)
