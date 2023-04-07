From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Ipu6 continuation
Date: Fri, 07 Apr 2023 14:51:43 +0000
Message-ID: <225160.rc1160755569@nixpkgs.nixlore.dev>
In-Reply-To: <225160.patch.0bf0d21e9b10@nixpkgs.nixlore.dev>
References: <225160@nixpkgs.nixlore.dev> <225160.patch.0bf0d21e9b10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225160#discussion_r1160755569
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/v4l2-relayd/default.nix b/pkgs/os-specific/linux/v4l2-relayd/default.nix
> @@ -0,0 +1,79 @@
> [...]
> +    autoreconfHook
> +    libtool
> +    makeWrapper
> +    pkg-config
> +    which
> +  ];
> +
> +  buildInputs = [ glib ] ++ gst;

```suggestion
  buildInputs = [
    glib
  ] ++ gst;
```
