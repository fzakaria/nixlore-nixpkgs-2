From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.picosnitch: init at 0.9.0
Date: Tue, 04 Jan 2022 21:38:55 +0000
Message-ID: <153499.rc778405483@nixpkgs.nixlore.dev>
In-Reply-To: <153499.patch.ab992cfbadf7@nixpkgs.nixlore.dev>
References: <153499@nixpkgs.nixlore.dev> <153499.patch.ab992cfbadf7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153499#discussion_r778405483
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/picosnitch/default.nix b/pkgs/tools/networking/picosnitch/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  };
> +
> +  propagatedBuildInputs = [ psutil dbus-python requests ];
> +
> +  pythonImportsCheck = [ "picosnitch" ];
> +
> +  meta = with lib; {
> +    description = "An extremely simple, reliable, and lightweight program for linux to help protect your privacy";

```suggestion
    description = "Tool for Linux to help protect your privacy";
```

It's an opinionated changes but a lot of adjectives do no help :wink:
