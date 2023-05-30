From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] docs: Reference packages directly in `allowUnfreePredicate`
Date: Tue, 30 May 2023 22:53:36 +0000
Message-ID: <232324.rc1210903401@nixpkgs.nixlore.dev>
In-Reply-To: <232324.patch.d851ded4cc84@nixpkgs.nixlore.dev>
References: <232324@nixpkgs.nixlore.dev> <232324.patch.d851ded4cc84@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232324#discussion_r1210903401
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/using/configuration.chapter.md b/doc/using/configuration.chapter.md
> @@ -100,14 +100,14 @@ There are several ways to tweak how Nix handles a package which has been marked
>      }
>      ```
>  
> -    For a more useful example, try the following. This configuration only allows unfree packages named roon-server and visual studio code:
> +    For a more useful example, try the following. This configuration only allows two specific unfree packages, "roon-server" and "vscode-fhs":

```suggestion
    The following example only allows two specific unfree packages:
```

No need to repeat information here, the example is perfectly clear.
