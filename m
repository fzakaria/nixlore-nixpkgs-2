From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pocket-casts: build from source
Date: Sun, 05 Feb 2023 05:54:52 +0000
Message-ID: <214678.rc1096627571@nixpkgs.nixlore.dev>
In-Reply-To: <214678.patch.4f6e19000246@nixpkgs.nixlore.dev>
References: <214678@nixpkgs.nixlore.dev> <214678.patch.4f6e19000246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214678#discussion_r1096627571
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/pocket-casts/default.nix b/pkgs/applications/audio/pocket-casts/default.nix
> @@ -1,55 +1,57 @@
> [...]
>  
>    meta = with lib; {
>      description = "Pocket Casts webapp, packaged for the Linux Desktop";
>      homepage = "https://github.com/felicianotech/pocket-casts-desktop-app";
> -    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
>      license = licenses.mit;
>      maintainers = with maintainers; [ wolfangaukang ];
>      platforms = [ "x86_64-linux" ];

```suggestion
    platforms = platforms.unix;
```

The package works perfectly under aarch64-linux and aarch64-darwin.
