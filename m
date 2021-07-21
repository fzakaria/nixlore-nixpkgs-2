From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clojupyter: init at 0.3.2
Date: Wed, 21 Jul 2021 23:41:20 +0000
Message-ID: <103560.rc674414036@nixpkgs.nixlore.dev>
In-Reply-To: <103560.patch.fc4d8d7c6424@nixpkgs.nixlore.dev>
References: <103560@nixpkgs.nixlore.dev> <103560.patch.fc4d8d7c6424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103560#discussion_r674414036
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -10170,6 +10170,8 @@ in
>    clisp = callPackage ../development/interpreters/clisp { };
>    clisp-tip = callPackage ../development/interpreters/clisp/hg.nix { };
>  
> +  clojupyter = callPackage ../applications/editors/jupyter-kernels/clojupyter { jdk = openjdk11; };

```suggestion
  clojupyter = callPackage ../applications/editors/jupyter-kernels/clojupyter {
    jdk = openjdk11;
  };
```
