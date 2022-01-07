From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] etcd_3_5: init at 3.5.1
Date: Fri, 07 Jan 2022 01:39:51 +0000
Message-ID: <153788.rc779975316@nixpkgs.nixlore.dev>
In-Reply-To: <153788.patch.271153fd258b@nixpkgs.nixlore.dev>
References: <153788@nixpkgs.nixlore.dev> <153788.patch.271153fd258b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153788#discussion_r779975316
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/etcd/3.5.nix b/pkgs/servers/etcd/3.5.nix
> @@ -0,0 +1,76 @@
> [...]
> +
> +  etcdserver = buildGoModule rec {
> +    pname = "etcdserver";
> +    version = etcdVersion;
> +
> +    vendorSha256 = "sha256-hJzmxCcwN6MTgE0NpjtFlm8pjZ83clQXv1k5YM8Gmes=";
> +
> +    doCheck = true;

This is the default for `buildGoModule`.
```suggestion
```
