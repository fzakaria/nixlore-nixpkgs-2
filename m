From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dcnnt: Init at 0.6.0
Date: Sun, 02 Jan 2022 17:05:00 +0000
Message-ID: <153222.rc777233545@nixpkgs.nixlore.dev>
In-Reply-To: <153222.patch.e6421b0549ae@nixpkgs.nixlore.dev>
References: <153222@nixpkgs.nixlore.dev> <153222.patch.e6421b0549ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153222#discussion_r777233545
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/dcnnt/default.nix b/pkgs/servers/dcnnt/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    homepage = "https://github.com/cyanomiko/dcnnt-py";
> +    description = "UI-less tool to connect Android phone with desktop";
> +    longDescription = ''
> +      Yet another tool to connect Android phone with desktop similar to
> +      KDE Connect.
> +    '';
> +    license = licenses.mit;
> +    platforms = platforms.all;

Set by buildPythonApplication
