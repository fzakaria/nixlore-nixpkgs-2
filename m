From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pkg/lolcat-rs
Date: Sun, 01 Oct 2023 22:40:59 +0000
Message-ID: <258479.rc1342197534@nixpkgs.nixlore.dev>
In-Reply-To: <258479.patch.3985a6bd7cd0@nixpkgs.nixlore.dev>
References: <258479@nixpkgs.nixlore.dev> <258479.patch.3985a6bd7cd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258479#discussion_r1342197534
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/lolcat-rs/default.nix b/pkgs/tools/misc/lolcat-rs/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +
> +  cargoHash = "sha256-hfcQsB4c+0/BmAV7Q0NUcGjedc35teDGRv5fDyyvp2c=";
> +
> +  meta = with lib; {
> +    description = "A rainbow version of cat, implemented in Rust for speed";
> +    homepage = "https://github.com/ur0/lolcat";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ mirrorwitch ];

```suggestion
    maintainers = with maintainers; [ mirrorwitch ];
    mainProgram = "lolcat";
```
