From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Enforce consistent formatting in maintainer list
Date: Sat, 14 Jan 2023 23:58:56 +0000
Message-ID: <210786.rc1070457354@nixpkgs.nixlore.dev>
In-Reply-To: <210786.rc1070456096@nixpkgs.nixlore.dev>
References: <210786@nixpkgs.nixlore.dev> <210786.rc1070456096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210786#discussion_r1070457354
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/format-maintainer-list/src/main.rs b/maintainers/scripts/format-maintainer-list/src/main.rs
> @@ -0,0 +1,153 @@
> [...]
> +fn print_optional_key_value(key: &str, value: Option<impl Debug>) {
> +    if let Some(v) = value {
> +        print_key_value(key, v);
> +    }
> +}
> +
> +const PRELUDE: &str = r#"/* List of NixOS maintainers.
> +    ```nix

This is taken from the existing file.
