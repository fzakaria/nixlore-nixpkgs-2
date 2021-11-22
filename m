From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Support XDG-conformant paths for internal Nix files
Date: Mon, 22 Nov 2021 22:14:16 +0000
Message-ID: <146515.rc754674450@nixpkgs.nixlore.dev>
In-Reply-To: <146515.patch.2ff1ea6c83dd@nixpkgs.nixlore.dev>
References: <146515@nixpkgs.nixlore.dev> <146515.patch.2ff1ea6c83dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146515#discussion_r754674450
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/from_md/configuration/user-mgmt.chapter.xml b/nixos/doc/manual/from_md/configuration/user-mgmt.chapter.xml
> @@ -74,7 +74,8 @@ users.groups.students.gid = 1000;
>    <para>
>      To make all nix tools available to this new user use `su - USER`
>      which opens a login shell (==shell that loads the profile) for given
> -    user. This will create the ~/.nix-defexpr symlink. So run:
> +    user. This will create the
> +    <literal>$XDG_DATA_HOME/nix/defexpr</literal> symlink. So run:

```suggestion
    <literal>$XDG_STATE_HOME/nix/defexpr</literal> symlink. So run:
```
