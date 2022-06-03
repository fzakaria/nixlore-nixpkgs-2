From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] libimobiledevice and friends: upgrade and cleanup
Date: Fri, 03 Jun 2022 15:07:53 +0000
Message-ID: <174072.rc889033431@nixpkgs.nixlore.dev>
In-Reply-To: <174072.patch.6cee98c8e59b@nixpkgs.nixlore.dev>
References: <174072@nixpkgs.nixlore.dev> <174072.patch.6cee98c8e59b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174072#discussion_r889033431
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libusbmuxd/default.nix b/pkgs/development/libraries/libusbmuxd/default.nix
> @@ -1,24 +1,42 @@
> [...]
>    meta = with lib; {
>      description = "A client library to multiplex connections from and to iOS devices";
> -    homepage    = "https://github.com/libimobiledevice/libusbmuxd";
> -    license     = licenses.lgpl21Plus;
> -    platforms   = platforms.linux ++ platforms.darwin;
> +    homepage = "https://github.com/libimobiledevice/libusbmuxd";
> +    license = licenses.lgpl21Plus;
> +    platforms = platforms.linux ++ platforms.darwin;

```suggestion
    platforms = platforms.unix;
```
