From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nflz: init at 1.0.2
Date: Sat, 18 Feb 2023 02:58:11 +0000
Message-ID: <216867.rc1110532513@nixpkgs.nixlore.dev>
In-Reply-To: <216867.patch.c4a002263cb0@nixpkgs.nixlore.dev>
References: <216867@nixpkgs.nixlore.dev> <216867.patch.c4a002263cb0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216867#discussion_r1110532513
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/nflz/default.nix b/pkgs/misc/nflz/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  cargoSha256 = "sha256-+SOoZFVJ6mASRKufQE4JmHGKR5rbBgg1PmCrI6dvvko=";
> +
> +  # Deactivate tests. Tests do not work in the package published on crates.io, as the folder
> +  # with test resources is not packaged.
> +  doCheck = false;
> +
> +  meta = with lib; {

```suggestion
  meta = {
```
