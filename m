From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_44_=E2=86=92_45?=
Date: Sun, 29 Oct 2023 22:21:43 +0000
Message-ID: <247766.rc1375523726@nixpkgs.nixlore.dev>
In-Reply-To: <247766.r1703044541@nixpkgs.nixlore.dev>
References: <247766@nixpkgs.nixlore.dev> <247766.r1703044541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247766#discussion_r1375523726
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/gnome-extensions.nix b/nixos/tests/gnome-extensions.nix
> @@ -0,0 +1,153 @@
> [...]
> +      "gsconnect"
> +      "system-monitor"
> +      "desktop-icons-ng-ding"
> +      "workspace-indicator"
> +      "vitals"
> +    ];
> +
> +    # Don't mind the indentation, this is what you get for code-generating a whitespace sensitive lanugage …

Maybe we should define the functions in Python and pass just a JSON value to the test runner.
