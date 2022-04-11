From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] emacs: add withSystemd option
Date: Mon, 11 Apr 2022 22:27:44 +0000
Message-ID: <161005.rc847790421@nixpkgs.nixlore.dev>
In-Reply-To: <161005.patch.e0faf61e7305@nixpkgs.nixlore.dev>
References: <161005@nixpkgs.nixlore.dev> <161005.patch.e0faf61e7305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161005#discussion_r847790421
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/generic.nix b/pkgs/applications/editors/emacs/generic.nix
> @@ -36,6 +35,8 @@
>    else if withMotif then "motif"
>    else if withAthena then "athena"
>    else "lucid")
> +, systemdSupport ? stdenv.isLinux
> +, systemd ? null

```suggestion
, systemd
```
