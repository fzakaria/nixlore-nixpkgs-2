From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] usbmuxd2: init at unstable-2022-02-07
Date: Sat, 10 Dec 2022 06:45:57 +0000
Message-ID: <204644.rc1044997746@nixpkgs.nixlore.dev>
In-Reply-To: <204644.rc1044857420@nixpkgs.nixlore.dev>
References: <204644@nixpkgs.nixlore.dev> <204644.rc1044857420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204644#discussion_r1044997746
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/usbmuxd2/default.nix b/pkgs/tools/misc/usbmuxd2/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +  ];
> +
> +  makeFlags = [
> +    "sbindir=${placeholder "out"}/bin"
> +  ];
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/tihmstar/usbmuxd2";

It is still recommended and used by more active projects like [palera1n](https://github.com/palera1n/palera1n).
I tried usbmuxd2 locally and it works better than usbmuxd for me (dont have to restart it and force kill the process)
