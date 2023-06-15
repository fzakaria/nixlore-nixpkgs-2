From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] plymouth: unstable-2021-10-18 -> unstable-2023-06-05
Date: Thu, 15 Jun 2023 11:25:10 +0000
Message-ID: <237908.rc1230863395@nixpkgs.nixlore.dev>
In-Reply-To: <237908.patch.5220b6e2e03e@nixpkgs.nixlore.dev>
References: <237908@nixpkgs.nixlore.dev> <237908.patch.5220b6e2e03e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237908#discussion_r1230863395
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/plymouth/default.nix b/pkgs/os-specific/linux/plymouth/default.nix
> @@ -1,102 +1,112 @@
> [...]
> +    "--localstatedir=/var"
> +    "-Dlogo=/etc/plymouth/logo.png"
> +    "-Dbackground-color=0x000000"
> +    "-Dbackground-start-color-stop=0x000000"
> +    "-Dbackground-end-color-stop=0x000000"
> +    "-Drelease-file=/etc/os-release"
> +    "-Dtracing=true"
> +    "-Dsystemd-integration=true"

Many of these are enabled by default with Meson port: https://gitlab.freedesktop.org/plymouth/plymouth/-/blob/a5eda165689864cc9a25ec14fd8c6da458598f42/meson_options.txt
