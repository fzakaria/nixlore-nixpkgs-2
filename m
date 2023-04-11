From: "mmlb" <mmlb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pacup: init at 1.1.0
Date: Tue, 11 Apr 2023 16:58:05 +0000
Message-ID: <224420.rc1163098460@nixpkgs.nixlore.dev>
In-Reply-To: <224420@nixpkgs.nixlore.dev>
References: <224420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224420#discussion_r1163098460
X-GitHub-Login: mmlb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pacup/default.nix b/pkgs/development/python-modules/pacup/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  # Fails because of impurities (network, git etc etc)
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "Help maintainers update pacscripts";
> +    longDescription = "Pacup (Pacscript Updater) is a maintainer helper tool to help maintainers update their pacscripts. It semi-automates the tedious task of updating pacscripts, and aims to make it a fun process for the maintainer!";
> +    homepage = "https://github.com/pacstall/pacup";
> +    license = licenses.gpl3Only;

also it seems like pacup is gplv3+ according to https://github.com/pacstall/pacup/blob/master/LICENSE_BOILERPLATE

```suggestion
    license = licenses.gpl3Plus;
```
