From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-limit: init at 0.0.4
Date: Thu, 28 Jan 2021 00:21:16 +0000
Message-ID: <110970.rc565732820@nixpkgs.nixlore.dev>
In-Reply-To: <110970.patch.06f62809cb49@nixpkgs.nixlore.dev>
References: <110970@nixpkgs.nixlore.dev> <110970.patch.06f62809cb49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110970#discussion_r565732820
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-limit/default.nix b/pkgs/development/tools/rust/cargo-limit/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  passthru = {
> +    updateScript = nix-update-script {
> +      attrPath = pname;
> +    };
> +  };
> +
> +  meta = with stdenv.lib; {
> +    description = ''Cargo subcommand "limit": reduces the noise of compiler messages'';

```suggestion
    description = "Cargo subcommand \"limit\": reduces the noise of compiler messages";
```
