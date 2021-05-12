From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erlang-ls: init at 0.15.0
Date: Wed, 12 May 2021 07:56:52 +0000
Message-ID: <122646.rc630810838@nixpkgs.nixlore.dev>
In-Reply-To: <122646.patch.a451d1e75b8e@nixpkgs.nixlore.dev>
References: <122646@nixpkgs.nixlore.dev> <122646.patch.a451d1e75b8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122646#discussion_r630810838
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/beam-modules/erlang-ls/default.nix b/pkgs/development/beam-modules/erlang-ls/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    cp _build/dap/bin/els_dap $out/bin/
> +  '';
> +  meta = {
> +    homepage = "https://github.com/erlang-ls/erlang_ls";
> +    description = "The Erlang Language Server";
> +    platforms = lib.platforms.unix;
> +    license = lib.licenses.asl20;
> +  };

```suggestion
  meta = with lib; {
    homepage = "https://github.com/erlang-ls/erlang_ls";
    description = "The Erlang Language Server";
    platforms = platforms.unix;
    license = licenses.asl20;
  };
```
