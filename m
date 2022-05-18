From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] persistent-evdev: init at unstable-2022-01-14
Date: Wed, 18 May 2022 21:46:20 +0000
Message-ID: <163226.rc876408477@nixpkgs.nixlore.dev>
In-Reply-To: <163226.patch.3f1ec25f902b@nixpkgs.nixlore.dev>
References: <163226@nixpkgs.nixlore.dev> <163226.patch.3f1ec25f902b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163226#discussion_r876408477
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/persistent-evdev.nix b/nixos/modules/services/misc/persistent-evdev.nix
> @@ -0,0 +1,64 @@
> [...]
> +      description = ''
> +        A set of virtual proxy device labels with backing physical device ids.
> +        </para>
> +        <para>
> +        Physical devices should already exist in <literal>/dev/input/by-id/</literal>.  Proxy
> +        devices will be automatically given a <literal>uinput-</literal> prefix.
> +        </para>
> +        <para>

See above.
