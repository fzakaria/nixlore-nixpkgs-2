From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_44_=E2=86=92_45?=
Date: Sun, 29 Oct 2023 22:31:06 +0000
Message-ID: <247766.rc1375525563@nixpkgs.nixlore.dev>
In-Reply-To: <247766.r1703044541@nixpkgs.nixlore.dev>
References: <247766@nixpkgs.nixlore.dev> <247766.r1703044541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247766#discussion_r1375525563
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/gnome-extensions.nix b/nixos/tests/gnome-extensions.nix
> @@ -0,0 +1,153 @@
> [...]
> +    # `success` is true if the dbus call was successful and output is what the
> +    # javascript evaluates to.
> +    eval = command: run "gdbus call --session -d org.gnome.Shell -o /org/gnome/Shell -m org.gnome.Shell.Eval ${command}";
> +
> +    # False when startup is done
> +    startingUp = eval "Main.layoutManager._startingUp";
> +
> +    # Extensions to keep always enabled together

Could you include why in the comment?
