From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wluma: init at 2.0.1
Date: Tue, 14 Dec 2021 18:21:43 +0000
Message-ID: <150725.rc768931996@nixpkgs.nixlore.dev>
In-Reply-To: <150725.patch.a94f0afd3f28@nixpkgs.nixlore.dev>
References: <150725@nixpkgs.nixlore.dev> <150725.patch.a94f0afd3f28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150725#discussion_r768931996
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/wayland/wluma/default.nix b/pkgs/tools/wayland/wluma/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ vulkan-loader ]}"
> +  '';
> +
> +  cargoSha256 = "sha256-dZBA6VeJRHmqpazRwjLP1kYcYYN5LCFWkIaXqp4/RkQ=";
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/maximbaz/wluma";
> +    description = "Automatic brightness adjustment based on screen contents and ALS.";

```suggestion
    description = "Automatic brightness adjustment based on screen contents and ALS";
    homepage = "https://github.com/maximbaz/wluma";
```
