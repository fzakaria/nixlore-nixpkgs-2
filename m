From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] editline: 1.17.0 -> 1.17.1 and add patch to fix Home and End key in tmux
Date: Tue, 01 Jun 2021 13:42:24 +0000
Message-ID: <124853.rc643114753@nixpkgs.nixlore.dev>
In-Reply-To: <124853.patch.c9149241a0ab@nixpkgs.nixlore.dev>
References: <124853@nixpkgs.nixlore.dev> <124853.patch.c9149241a0ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124853#discussion_r643114753
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/editline/default.nix b/pkgs/development/libraries/editline/default.nix
> @@ -1,32 +1,36 @@
> [...]
>    outputs = [ "out" "dev" "man" "doc" ];
>  
> +  passthru.updateScript = nix-update-script {
> +    attrPath = pname;
> +  };
> +
>    meta = with lib; {
>      homepage = "https://troglobit.com/editline.html";

```suggestion
    homepage = "https://troglobit.com/projects/editline/";
```
