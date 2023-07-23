From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fetch9front: init
Date: Sun, 23 Jul 2023 16:13:06 +0000
Message-ID: <244010.rc1271475041@nixpkgs.nixlore.dev>
In-Reply-To: <244010.patch.a978e48e5201@nixpkgs.nixlore.dev>
References: <244010@nixpkgs.nixlore.dev> <244010.patch.a978e48e5201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244010#discussion_r1271475041
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/rc-9front/default.nix b/pkgs/shells/rc-9front/default.nix
> @@ -32,6 +35,7 @@ stdenv.mkDerivation {
>    '';
>  
>    passthru.shellPath = "/bin/rc";
> +  passthru.updateScript = unstableGitUpdater { deepClone = true; };

```suggestion
  passthru = {
    shellPath = "/bin/rc";
    updateScript = unstableGitUpdater { deepClone = true; };
  };
```
