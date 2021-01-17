From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-readme: init at 3.2.0
Date: Sun, 17 Jan 2021 08:12:26 +0000
Message-ID: <109591.rc559095120@nixpkgs.nixlore.dev>
In-Reply-To: <109591.patch.75658b374b81@nixpkgs.nixlore.dev>
References: <109591@nixpkgs.nixlore.dev> <109591.patch.75658b374b81@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109591#discussion_r559095120
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-readme/default.nix b/pkgs/development/tools/rust/cargo-readme/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  patches = [
> +    ./unused_return.patch
> +  ];
> +
> +  meta = with lib; {
> +    description = "Generate README.md from docstrings";
> +    homepage = "https://github.com/livioribeiro/cargo-readme";
> +    license = licenses.mit;

The code is dual-licensed under [MIT](https://github.com/livioribeiro/cargo-readme/blob/master/LICENSE-MIT) and [Apache Software License 2.0](https://github.com/livioribeiro/cargo-readme/blob/master/LICENSE-APACHE).

```suggestion
    license = with licenses; [ mit asl20 ];
```
