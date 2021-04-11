From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kooha: init at 1.1.1
Date: Sun, 11 Apr 2021 14:28:02 +0000
Message-ID: <119102.rc611196937@nixpkgs.nixlore.dev>
In-Reply-To: <119102.patch.77a2fadc4be2@nixpkgs.nixlore.dev>
References: <119102@nixpkgs.nixlore.dev> <119102.patch.77a2fadc4be2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119102#discussion_r611196937
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -23722,6 +23722,8 @@ in
>  
>    konversation = libsForQt5.callPackage ../applications/networking/irc/konversation { };
>  
> +  kooha = callPackage ../applications/video/kooha {};

```suggestion
  kooha = callPackage ../applications/video/kooha { };
```
