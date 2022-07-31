From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protoc-gen-rust: init at 3.1.0
Date: Sun, 31 Jul 2022 03:06:53 +0000
Message-ID: <183943.rc933917964@nixpkgs.nixlore.dev>
In-Reply-To: <183943.patch.ea836299d645@nixpkgs.nixlore.dev>
References: <183943@nixpkgs.nixlore.dev> <183943.patch.ea836299d645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183943#discussion_r933917964
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/protoc-gen-rust/default.nix b/pkgs/development/tools/protoc-gen-rust/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  doCheck = true;
> +
> +  meta = with lib; {
> +    description = "Protobuf plugin for generating Rust code";
> +    homepage = "https://github.com/stepancheg/rust-protobuf";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ lucperkins ];
> +    mainProgram = "protoc-gen-rust";

This is the package name by default, so this can be removed as long as the package name was fixed.

```suggestion
```
