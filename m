From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_neard:_0.16_=E2=86=92_0.18?=
Date: Tue, 30 Nov 2021 17:31:18 +0000
Message-ID: <147005.rc759508880@nixpkgs.nixlore.dev>
In-Reply-To: <147005.rc759506824@nixpkgs.nixlore.dev>
References: <147005@nixpkgs.nixlore.dev> <147005.rc759506824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147005#discussion_r759508880
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/neard/default.nix b/pkgs/servers/neard/default.nix
> @@ -1,26 +1,63 @@
> [...]
> +    glib
> +    dbus
> +    libnl
> +  ] ++ (with python2Packages; [
> +    python
> +  ]);
> +
> +  pythonPath = with python2Packages; [

Unfortunately not.
