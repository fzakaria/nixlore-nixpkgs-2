From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tokio-console: init at 0.1.0
Date: Mon, 20 Dec 2021 13:13:32 +0000
Message-ID: <151383.rc772353218@nixpkgs.nixlore.dev>
In-Reply-To: <151383.patch.6245018b1960@nixpkgs.nixlore.dev>
References: <151383@nixpkgs.nixlore.dev> <151383.patch.6245018b1960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151383#discussion_r772353218
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/tokio-console/default.nix b/pkgs/development/tools/tokio-console/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  meta = with lib; {
> +    description = "A debugger for asynchronous Rust code";
> +    homepage = "https://github.com/tokio-rs/console";
> +    license = with licenses; [ mit ];
> +    maintainers = with maintainers; [ max-niederman ];
> +  };
> +}
> +

```suggestion
```
