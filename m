From: "lorenzleutgeb" <lorenzleutgeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bumblebee-status: init at 2.2.0
Date: Mon, 02 Oct 2023 15:50:00 +0000
Message-ID: <254772.rc1342873583@nixpkgs.nixlore.dev>
In-Reply-To: <254772.patch.51e20bb809fb@nixpkgs.nixlore.dev>
References: <254772@nixpkgs.nixlore.dev> <254772.patch.51e20bb809fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254772#discussion_r1342873583
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/i3/bumblebee-status/default.nix b/pkgs/applications/window-managers/i3/bumblebee-status/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +
> +    # Make themes available for bumblebee-status to detect them
> +    cp -r ./themes $out/${python3.sitePackages}
> +  '';
> +
> +  meta = with lib; {
> +    description = "bumblebee-status is a modular, theme-able status line generator for the i3 window manager.";
> +    homepage = "https://bumblebee-status.readthedocs.io/";

```suggestion
    homepage = "https://github.com/tobi-wan-kenobi/bumblebee-status";
```

I'm not sure whether this should refer to the documentation page. I think it is more common to refer to the repository on GitHub in such cases.
