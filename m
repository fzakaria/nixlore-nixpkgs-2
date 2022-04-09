From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bore-cli: init at 0.2.1
Date: Sat, 09 Apr 2022 22:36:37 +0000
Message-ID: <168061.rc846687380@nixpkgs.nixlore.dev>
In-Reply-To: <168061.patch.c64db264bb87@nixpkgs.nixlore.dev>
References: <168061@nixpkgs.nixlore.dev> <168061.patch.c64db264bb87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168061#discussion_r846687380
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/bore-cli/default.nix b/pkgs/tools/networking/bore-cli/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  };
> +
> +  cargoSha256 = "sha256-fNsMNU4npChqyIeonMSc6AjcBxVYVJhiG++HkQ3FM9M=";
> +
> +  # tests do not find grcov path correctly
> +  meta = with lib; {
> +    description =
> +      "Rust tool to create TCP tunnels";

```suggestion
    description = "Rust tool to create TCP tunnels";
```
