From: "kalebpace" <kalebpace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] balena-cli: 15.1.1 -> 15.2.2
Date: Mon, 10 Apr 2023 15:02:49 +0000
Message-ID: <224403.rc1161798843@nixpkgs.nixlore.dev>
In-Reply-To: <224403.patch.33b880eef8fb@nixpkgs.nixlore.dev>
References: <224403@nixpkgs.nixlore.dev> <224403.patch.33b880eef8fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224403#discussion_r1161798843
X-GitHub-Login: kalebpace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/balena-cli/default.nix b/pkgs/tools/admin/balena-cli/default.nix
> @@ -16,13 +16,13 @@ let
>    }.${system} or throwSystem;
>  
>    sha256 = {
> -    x86_64-linux = "0gxki6w8p7ihv0zy02978hg8i242algiw0wpcajrvbx1ncbcb7yn";
> +    x86_64-linux = "sha256-5Wj68stbxlKu+68AjnC9EePBYJ6Ga/FOvdL0Jt5V7xA=";
>      x86_64-darwin = "1ihxyf35px3s6q2yk4p3dy03rcj93hy96bj3pxqlv0rp05gnsf02";
>      aarch64-darwin = "1ihxyf35px3s6q2yk4p3dy03rcj93hy96bj3pxqlv0rp05gnsf02";
>      x86_64-windows = "104hc3qvs04l2hmjmp0bcjr5g5scp4frhprk1fpszziqhdmhwa40";

What is the best way to add these hashes? May I push to this branch with the updates?

```
x86_64-darwin = "sha256-eW6WtS4BMvQDJ9zEJWniXZVqfHPD2N0NZt90dBfhxBI=";
aarch64-darwin = "sha256-eW6WtS4BMvQDJ9zEJWniXZVqfHPD2N0NZt90dBfhxBI=";
x86_64-windows = "sha256-ociIIxtZ4v7mSedwPvRzELrj1OEddcdyNEOYeBL8iIg=";
```
