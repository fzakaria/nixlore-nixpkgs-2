From: "loicreynier" <loicreynier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] magic-wormhole-rs: init at 0.3.0
Date: Thu, 17 Mar 2022 10:42:55 +0000
Message-ID: <164476.rc828983185@nixpkgs.nixlore.dev>
In-Reply-To: <164476.patch.dc39d05a53af@nixpkgs.nixlore.dev>
References: <164476@nixpkgs.nixlore.dev> <164476.patch.dc39d05a53af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164476#discussion_r828983185
X-GitHub-Login: loicreynier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/magic-wormhole-rs/default.nix b/pkgs/tools/networking/magic-wormhole-rs/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  cargoPatches = [ ./Cargo.toml.patch ];
> +  cargoSha256 = "sha256-DG1kyukgzDbolX9Mg9hK1TRyzIWbAX6f54jSM8clj/c=";
> +
> +  # all tests involve networking and are bound fail
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "This is a Rust port of the Python version";

```suggestion
    description = "Rust port of the the Python file-sharing tool magicwormhole";
```
I suggest to specify in the description what the package does even if it is a port.
