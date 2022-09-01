From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buf-language-server: init at unstable-2022-08-19
Date: Thu, 01 Sep 2022 18:48:27 +0000
Message-ID: <189307.rc960994906@nixpkgs.nixlore.dev>
In-Reply-To: <189307.patch.868783936a5d@nixpkgs.nixlore.dev>
References: <189307@nixpkgs.nixlore.dev> <189307.patch.868783936a5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189307#discussion_r960994906
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/buf-language-server/default.nix b/pkgs/development/tools/buf-language-server/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  };
> +
> +  vendorSha256 = "sha256-ORzCOmBx6k1GZj6pYLhqPsdneCc7Tt1yHpI5mw5ruFU=";
> +
> +  meta = with pkgs.lib; {
> +    description = "Language server for protocol buffers";
> +    license = licenses.asl20;
> +    platforms = platforms.unix;

This is the default.
```suggestion
```
