From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Support XDG-conformant paths for internal Nix files
Date: Mon, 22 Nov 2021 22:13:02 +0000
Message-ID: <146515.rc754673799@nixpkgs.nixlore.dev>
In-Reply-To: <146515.patch.2ff1ea6c83dd@nixpkgs.nixlore.dev>
References: <146515@nixpkgs.nixlore.dev> <146515.patch.2ff1ea6c83dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146515#discussion_r754673799
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/configuration/user-mgmt.chapter.md b/nixos/doc/manual/configuration/user-mgmt.chapter.md
> @@ -64,7 +64,7 @@ account named `alice`:
>  
>  To make all nix tools available to this new user use \`su - USER\` which
>  opens a login shell (==shell that loads the profile) for given user.
> -This will create the \~/.nix-defexpr symlink. So run:
> +This will create the `$XDG_DATA_HOME/nix/defexpr` symlink. So run:

```suggestion
This will create the `$XDG_STATE_HOME/nix/defexpr` symlink. So run:
```
